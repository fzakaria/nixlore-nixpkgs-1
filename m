From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcuboot-imgtool: init at 1.10.0
Date: Tue, 31 Oct 2023 00:38:02 +0000
Message-ID: <264443.c1786256982@nixpkgs.nixlore.dev>
In-Reply-To: <264443@nixpkgs.nixlore.dev>
References: <264443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264443#issuecomment-1786256982
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this really a library package? Looks like an application to me, in which case it should live outside the python package set and use `buildPythonApplication`.
