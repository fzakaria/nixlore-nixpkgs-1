From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dnsproxy: init module
Date: Thu, 07 Mar 2024 23:27:42 +0000
Message-ID: <288033.rc1516977986@nixpkgs.nixlore.dev>
In-Reply-To: <288033.rc1516777406@nixpkgs.nixlore.dev>
References: <288033@nixpkgs.nixlore.dev> <288033.rc1516777406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288033#discussion_r1516977986
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnsproxy.nix b/nixos/modules/services/networking/dnsproxy.nix
> @@ -0,0 +1,113 @@
> [...]
> +    };
> +
> +    settings = mkOption {
> +      type = yaml.type;
> +      default = { };
> +      example = literalExpression ''
> +        {
> +          bootstrap = [

I've added it since it is the example one upstream. I think a few fields are not very relevant, so I'll take those out.
