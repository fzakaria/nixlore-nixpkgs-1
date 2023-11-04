From: "selfuryon" <selfuryon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crossplane-cli: init at 1.14.3
Date: Sat, 04 Nov 2023 12:27:51 +0000
Message-ID: <265354.rc1382383090@nixpkgs.nixlore.dev>
In-Reply-To: <265354.rc1382338354@nixpkgs.nixlore.dev>
References: <265354@nixpkgs.nixlore.dev> <265354.rc1382338354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265354#discussion_r1382383090
X-GitHub-Login: selfuryon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/crossplane-cli/default.nix b/pkgs/applications/networking/cluster/crossplane-cli/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  postInstall = ''
> +    mv $out/bin/crank $out/bin/crossplane-cli
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://www.crossplane.io/";
> +    changelog = "https://github.com/crossplane/crossplane/releases/tag/v${version}";
> +    description = "The crossplane CLI provides utilities to make using Crossplane easier";

Done
