From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gem5, m5ops: init at 24.1.0.1
Date: Fri, 06 Jun 2025 20:08:22 +0000
Message-ID: <375739.rc2132849289@nixpkgs.nixlore.dev>
In-Reply-To: <375739@nixpkgs.nixlore.dev>
References: <375739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375739#discussion_r2132849289
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gem5/m5ops.nix b/pkgs/by-name/ge/gem5/m5ops.nix
> @@ -0,0 +1,53 @@
> +{
> +  fetchFromGitHub,
> +  glibc,
> +  isa ? "x86",

I assume this is the simulation target? Are other ISAs available? please list them in a comment for both packages if yes
