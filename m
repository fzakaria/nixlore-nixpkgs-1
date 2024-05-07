From: "twstagg" <twstagg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rimsort: init at 1.0.6.2-hf-unstable-2024-04-26
Date: Tue, 07 May 2024 18:42:47 +0000
Message-ID: <304943.rc1592917570@nixpkgs.nixlore.dev>
In-Reply-To: <304943.rc1580062001@nixpkgs.nixlore.dev>
References: <304943@nixpkgs.nixlore.dev> <304943.rc1580062001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304943#discussion_r1592917570
X-GitHub-Login: twstagg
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

Hello. I am the guy you speak of. I am not sure what you are referring to that i am supposed to have deleted or not responded to.

I am open to supporting NixOS upstream, but am only willing to support code that we work on upstream. I am always open to discussing further, however limited my direct involvement in implementing may be.

I am not really trying to provide support for these patches specifically, and i think that some of what i have looked at warrants discussion. Some of those comments and observations i initially had probably got lost on the discord.
