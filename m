From: "mtoohey31" <mtoohey31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gem5, m5ops: init at 24.1.0.1
Date: Sat, 07 Jun 2025 22:06:07 +0000
Message-ID: <375739.rc2134180970@nixpkgs.nixlore.dev>
In-Reply-To: <375739.rc2132849289@nixpkgs.nixlore.dev>
References: <375739@nixpkgs.nixlore.dev> <375739.rc2132849289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375739#discussion_r2134180970
X-GitHub-Login: mtoohey31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gem5/m5ops.nix b/pkgs/by-name/ge/gem5/m5ops.nix
> @@ -0,0 +1,53 @@
> +{
> +  fetchFromGitHub,
> +  glibc,
> +  isa ? "x86",

Yes that's correct. I've added comments with the current options for all the random string arguments in 120221b7da9a6f56c0ea3187faa82a3bc41d1787.
