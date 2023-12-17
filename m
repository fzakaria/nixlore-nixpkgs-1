From: "BlankParticle" <BlankParticle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nautilus-open-in-blackbox: init at 0.1.1
Date: Sun, 17 Dec 2023 04:44:32 +0000
Message-ID: <268752.rc1429014821@nixpkgs.nixlore.dev>
In-Reply-To: <268752.rc1427553043@nixpkgs.nixlore.dev>
References: <268752@nixpkgs.nixlore.dev> <268752.rc1427553043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268752#discussion_r1429014821
X-GitHub-Login: BlankParticle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nautilus-open-in-blackbox/package.nix b/pkgs/by-name/na/nautilus-open-in-blackbox/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  src = fetchFromGitHub
> +    {
> +      owner = "ppvan";
> +      repo = pname;
> +      rev = version;
> +      hash = "sha256-5rvh3qNalpjamcBVQrnAW6GxhwPPlRxP5h045YDqvrM=";
> +    };

Sorry, I looked over the formatting, I think It was auto formatted. Anyways I have fixed the formatting
