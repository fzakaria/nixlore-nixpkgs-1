From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-brother-dcpt725dw: init at 3.5.0-1
Date: Tue, 17 Sep 2024 13:00:41 +0000
Message-ID: <330680.c2355706095@nixpkgs.nixlore.dev>
In-Reply-To: <330680@nixpkgs.nixlore.dev>
References: <330680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330680#issuecomment-2355706095
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgs/misc/cups/drivers/` is just a folder, and would require an entry into `pkgs/top-level/all-packages.nix` as well to work. New entries into that file are now disallowed.

`pkgs/by-name` is special and is traversed programatically, and is the new standard.
