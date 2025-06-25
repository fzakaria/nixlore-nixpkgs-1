From: "rrvsh" <rrvsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init module
Date: Wed, 25 Jun 2025 18:35:54 +0000
Message-ID: <412668.rc2167360703@nixpkgs.nixlore.dev>
In-Reply-To: <412668.rc2167351496@nixpkgs.nixlore.dev>
References: <412668@nixpkgs.nixlore.dev> <412668.rc2167351496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412668#discussion_r2167360703
X-GitHub-Login: rrvsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
> @@ -0,0 +1,188 @@
> [...]
> +                  baseURL = "https://openrouter.ai/api/v1";
> +                  models = {
> +                    default = ["meta-llama/llama-3-70b-instruct"];
> +                    fetch = true;
> +                  };
> +                  titleConvo = true;
> +                  titleModule = "meta-llama/llama-3-70b-instruct";
> +                  dropParams = ["stop"];

Thanks for catching this - my nested formatting is a bit weirdly configured
