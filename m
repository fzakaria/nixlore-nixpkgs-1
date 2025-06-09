From: "Neurofibromin" <Neurofibromin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfaomp: init at 0.4.2
Date: Mon, 09 Jun 2025 09:34:37 +0000
Message-ID: <414760.rc2135393403@nixpkgs.nixlore.dev>
In-Reply-To: <414760.rc2134107450@nixpkgs.nixlore.dev>
References: <414760@nixpkgs.nixlore.dev> <414760.rc2134107450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414760#discussion_r2135393403
X-GitHub-Login: Neurofibromin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mf/mfaomp/package.nix b/pkgs/by-name/mf/mfaomp/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  inherit pname;
> +
> +  src = fetchFromGitHub {
> +    owner = "Neurofibromin";
> +    repo = "mfaomp";
> +    rev = "v${version}";
> +    #    sha256 = pkgs.lib.fakeSha256;
> +    sha256 = "sha256-nh7prQzqPbRQUYzJUZ4cAILdn2ElRdEkiRXyJdrtf9A=";

Done
