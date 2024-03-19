From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stripzip-rs: init at 0.0.2, canonicalize-jars-hook: use stripzip-rs, canonicalize-jar: remove
Date: Tue, 19 Mar 2024 01:36:58 +0000
Message-ID: <286805.rc1529563552@nixpkgs.nixlore.dev>
In-Reply-To: <286805.patch.ee881b870911@nixpkgs.nixlore.dev>
References: <286805@nixpkgs.nixlore.dev> <286805.patch.ee881b870911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286805#discussion_r1529563552
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stripzip-rs/package.nix b/pkgs/by-name/st/stripzip-rs/package.nix

I'm just wondering why this needs to be a rust binary, and not a shell script. Is it not common practice to implement these things in shell scripts?
