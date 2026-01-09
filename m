From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chime: init at 0.7-unstable-2023-03-06
Date: Fri, 09 Jan 2026 12:57:36 +0000
Message-ID: <367491.c3728815068@nixpkgs.nixlore.dev>
In-Reply-To: <367491@nixpkgs.nixlore.dev>
References: <367491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367491#issuecomment-3728815068
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably you need to add a `postInstall` that copies the relevant files.
