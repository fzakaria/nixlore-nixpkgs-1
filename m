From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phase: init at 1.18.6
Date: Fri, 22 Nov 2024 11:29:35 +0000
Message-ID: <357946.rc1853769450@nixpkgs.nixlore.dev>
In-Reply-To: <357946.patch.61c384808f8a@nixpkgs.nixlore.dev>
References: <357946@nixpkgs.nixlore.dev> <357946.patch.61c384808f8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357946#discussion_r1853769450
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -15736,6 +15736,12 @@
> [...]
>      keys = [ { fingerprint = "9B1A 7906 5D2F 2B80 6C8A  5A1C 7D2A CDAF 4653 CF28"; } ];
>    };
> +  nimish = {
> +    email = "nimish@phase.dev";
> +    name = "Nimish Karmali";
> +    github = "nimish-ks";
> +    githubId = 85357445;
> +  };

Should be a separate commit
