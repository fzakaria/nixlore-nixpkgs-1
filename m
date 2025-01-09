From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wavelog: init at 1.9.1
Date: Thu, 09 Jan 2025 00:35:16 +0000
Message-ID: <371658.rc1908031365@nixpkgs.nixlore.dev>
In-Reply-To: <371658.rc1908019804@nixpkgs.nixlore.dev>
References: <371658@nixpkgs.nixlore.dev> <371658.rc1908019804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371658#discussion_r1908031365
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wavelog/package.nix b/pkgs/by-name/wa/wavelog/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +stdenvNoCC.mkDerivation rec {
> +  pname = "wavelog";
> +  version = "1.9.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "wavelog";
> +    repo = pname;
> +    rev = version;

I will gladly change this, but can you link to me/explain why this change is better?
