From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sscep: init at 0.10.0
Date: Fri, 06 Sep 2024 08:15:41 +0000
Message-ID: <336812.rc1746693625@nixpkgs.nixlore.dev>
In-Reply-To: <336812.patch.35c38039443a@nixpkgs.nixlore.dev>
References: <336812@nixpkgs.nixlore.dev> <336812.patch.35c38039443a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336812#discussion_r1746693625
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sscep/package.nix b/pkgs/by-name/ss/sscep/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    autoreconfHook
> +    pkg-config
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Client-only implementation of the SCEP (Cisco System's Simple Certificate Enrollment Protocol).";

```suggestion
    description = "Client-only implementation of the SCEP (Cisco System's Simple Certificate Enrollment Protocol)";
```
