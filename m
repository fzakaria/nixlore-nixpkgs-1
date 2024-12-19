From: "DataHearth" <DataHearth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kestra: init at 0.20.0
Date: Thu, 19 Dec 2024 12:25:19 +0000
Message-ID: <365630.rc1891842355@nixpkgs.nixlore.dev>
In-Reply-To: <365630.patch.5b5048daf4be@nixpkgs.nixlore.dev>
References: <365630@nixpkgs.nixlore.dev> <365630.patch.5b5048daf4be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365630#discussion_r1891842355
X-GitHub-Login: DataHearth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kestra/default.nix b/pkgs/development/python-modules/kestra/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "kestra"
> +  ];
> +
> +  meta = {
> +    description = "Kestra is an infinitely scalable orchestration and scheduling platform, creating, running, scheduling, and monitoring millions of complex pipelines.";

Done :+1:
