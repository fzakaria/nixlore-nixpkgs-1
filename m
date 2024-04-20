From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openpomodoro-cli: init at 0.3.0
Date: Sat, 20 Apr 2024 10:18:54 +0000
Message-ID: <305515.rc1573236233@nixpkgs.nixlore.dev>
In-Reply-To: <305515@nixpkgs.nixlore.dev>
References: <305515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305515#discussion_r1573236233
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/openpomodoro-cli/default.nix b/pkgs/applications/misc/openpomodoro-cli/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    hash = "sha256-h/o4yxrZ8ViHhN2JS0ZJMfvcJBPCsyZ9ZQw9OmKnOfY=";
> +  };
> +
> +  vendorHash = "sha256-BR9d/PMQ1ZUYWSDO5ID2bkTN+A+VbaLTlz5t0vbkO60=";
> +
> +  ldflags = [
> +    "-X=main.Version=${version}"
> +  ];

Could you please give it a try with those additional flags?

```suggestion
  ldflags = [
    "-w"
    "-s"
    "-X=main.Version=${version}"
  ];
```
