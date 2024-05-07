From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rimsort: init at 1.0.6.2-hf-unstable-2024-04-26
Date: Tue, 07 May 2024 18:33:16 +0000
Message-ID: <304943.rc1592907611@nixpkgs.nixlore.dev>
In-Reply-To: <304943.rc1580062001@nixpkgs.nixlore.dev>
References: <304943@nixpkgs.nixlore.dev> <304943.rc1580062001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304943#discussion_r1592907611
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rimsort/package.nix b/pkgs/by-name/ri/rimsort/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +    owner = "RimSort";
> +    repo = "RimSort";
> +    rev = "794a20f99a499edbd98a0c15ea425ad86c72ca1b";
> +    hash = "sha256-5ldheNcItNfXRysAGoCi8djLfCfmwLDfW8a3mFjzUQs=";
> +  };
> +
> +  patches = [
> +    ./make-nix-compatible.patch

@nyabinary no. the rimsort guy didn't reply to my messages about this specifically and seemingly deleted another nix-related thread. 

i redid my patches in a way that is much cleaner but it also turned out to be significantly more lines changed to make it pretty

i'm just going to close this pr for now because i realize im not interested in maintaining rimsort as it is now. i'll leave my branch alive on my fork in case either someone else wants to pick it up or if eventually the generic changes can be upstreamed
