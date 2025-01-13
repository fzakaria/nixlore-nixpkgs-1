From: "DataHearth" <DataHearth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kestra: init at 0.20.0
Date: Mon, 13 Jan 2025 15:20:33 +0000
Message-ID: <365630.rc1913365642@nixpkgs.nixlore.dev>
In-Reply-To: <365630.rc1913242579@nixpkgs.nixlore.dev>
References: <365630@nixpkgs.nixlore.dev> <365630.rc1913242579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365630#discussion_r1913365642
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
> +    description = "Infinitely scalable orchestration and scheduling platform, creating, running, scheduling, and monitoring millions of complex pipelines.";

Sure. I'll fix it alongside the pytest check 👍 .
