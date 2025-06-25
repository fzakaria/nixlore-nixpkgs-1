From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init module
Date: Wed, 25 Jun 2025 18:29:54 +0000
Message-ID: <412668.rc2167351496@nixpkgs.nixlore.dev>
In-Reply-To: <412668.patch.d7fa95990fd8@nixpkgs.nixlore.dev>
References: <412668@nixpkgs.nixlore.dev> <412668.patch.d7fa95990fd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412668#discussion_r2167351496
X-GitHub-Login: 06kellyjac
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

```suggestion
                    default = [ "meta-llama/llama-3-70b-instruct" ];
                    fetch = true;
                  };
                  titleConvo = true;
                  titleModule = "meta-llama/llama-3-70b-instruct";
                  dropParams = [ "stop" ];
```

I think if this example nix was nixfmt-ed it'd at least have spaces within single element lists, if not newlines.
