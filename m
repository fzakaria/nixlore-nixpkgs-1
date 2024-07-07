From: "aos" <aos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypilot: init at 0.6.0
Date: Sun, 07 Jul 2024 14:07:52 +0000
Message-ID: <324602.rc1667701938@nixpkgs.nixlore.dev>
In-Reply-To: <324602.patch.b9bc4a9d299c@nixpkgs.nixlore.dev>
References: <324602@nixpkgs.nixlore.dev> <324602.patch.b9bc4a9d299c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324602#discussion_r1667701938
X-GitHub-Login: aos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skypilot/package.nix b/pkgs/by-name/sk/skypilot/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    longDescription = ''
> +      SkyPilot is a framework for running LLMs, AI, and batch jobs on any
> +      cloud, offering maximum cost savings, highest GPU availability, and
> +      managed execution.
> +    '';
> +    homepage = "https://github.com/skypilot-org/skypilot";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.bmaintainers; [ seanrmurphy ];

```suggestion
    maintainers = with lib.maintainers; [ seanrmurphy ];
```
