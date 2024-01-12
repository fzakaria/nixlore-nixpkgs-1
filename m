From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hedgedoc hardening regresses Sqlite backend
Date: Fri, 12 Jan 2024 23:44:09 +0000
Message-ID: <280588.c1890149844@nixpkgs.nixlore.dev>
In-Reply-To: <280588@nixpkgs.nixlore.dev>
References: <280588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280588#issuecomment-1890149844
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah this is expected when using `ProtectSystem="strict"`, see <https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html>
