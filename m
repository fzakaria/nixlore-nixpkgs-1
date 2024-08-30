From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-dotnet-module: reintroduce tmpdir fix
Date: Fri, 30 Aug 2024 13:36:05 +0000
Message-ID: <338377.c2321285503@nixpkgs.nixlore.dev>
In-Reply-To: <338377@nixpkgs.nixlore.dev>
References: <338377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338377#issuecomment-2321285503
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Inside nix-shell, TMPDIR (used by mktemp) is set to /run/user/<uid> which is usually a tmpfs stored in RAM.

To me this sounds like `nix-shell` is setting it, but I believe it uses /tmp unless you have TMPDIR set when you call `nix-shell`.  Is that right?
