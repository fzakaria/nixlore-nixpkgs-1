From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.editableInstallHook: init
Date: Sun, 19 Nov 2023 06:21:57 +0000
Message-ID: <265375.c1817761575@nixpkgs.nixlore.dev>
In-Reply-To: <265375@nixpkgs.nixlore.dev>
References: <265375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265375#issuecomment-1817761575
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's better if we just kill off `setuptoolsShellHook`.
It's an ugly hack, and one that isn't even in use anywhere in nixpkgs.
