From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flawz: init at 0.2.0
Date: Tue, 21 May 2024 08:34:55 +0000
Message-ID: <312751.rc1607886335@nixpkgs.nixlore.dev>
In-Reply-To: <312751.patch.f71a753d66c2@nixpkgs.nixlore.dev>
References: <312751@nixpkgs.nixlore.dev> <312751.patch.f71a753d66c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312751#discussion_r1607886335
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1174,6 +1174,15 @@
> [...]
> +    email = "anas.elgarhy.dev@gmail.com";
> +    github = "0x61nas";
> +    githubId = 44965145;
> +    name = "Anas Elgarhy";
> +    keys = [{
> +      fingerprint = "E10B D192 9231 08C7 3C35 7EC3 83E0 3DC6 F383 4086";
> +    }];
> +  };

Please separate this out to its own commit, titled `maintainers: add anas`
