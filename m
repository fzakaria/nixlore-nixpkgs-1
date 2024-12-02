From: "Kernald" <Kernald@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: paperless-ngx
Date: Mon, 02 Dec 2024 22:32:37 +0000
Message-ID: <361006.c2513105435@nixpkgs.nixlore.dev>
In-Reply-To: <361006@nixpkgs.nixlore.dev>
References: <361006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361006#issuecomment-2513105435
X-GitHub-Login: Kernald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, I'm getting the same error on my NixOS machine. That's with `9223372036854775807` as my `/proc/sys/fs/file-max`, which intuitively sounds like a _lot_... `lsof | wc -l` gives me `679705`, so nowhere close to the actual limit. I wonder if Nix builds run in a more limited sandbox?
