From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rwalk: init at 0.9.0
Date: Sun, 29 Dec 2024 16:56:57 +0000
Message-ID: <366586.c2564781449@nixpkgs.nixlore.dev>
In-Reply-To: <366586@nixpkgs.nixlore.dev>
References: <366586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366586#issuecomment-2564781449
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC, embedding the `cargo.lock` file is not necessary any more. Have a look at https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/by-name/ty/typst/package.nix#L79
