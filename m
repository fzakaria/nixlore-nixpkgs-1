From: "accelbread" <accelbread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: File set library tracking issue and feature requests
Date: Sun, 10 Dec 2023 21:31:57 +0000
Message-ID: <266356.c1849091386@nixpkgs.nixlore.dev>
In-Reply-To: <266356@nixpkgs.nixlore.dev>
References: <266356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266356#issuecomment-1849091386
X-GitHub-Login: accelbread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps it would make sense to not fall back to `builtins.readDir`, since all supported Nix verisons have `builtins.readFileType`? If the error was something like "builtins does not have attribute readFileType", it would be easy to tell that one is using an old Nix.
