From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.ament-package: init at 0.17.2
Date: Mon, 21 Apr 2025 23:35:29 +0000
Message-ID: <399311.rc2053107578@nixpkgs.nixlore.dev>
In-Reply-To: <399311.r2782414226@nixpkgs.nixlore.dev>
References: <399311@nixpkgs.nixlore.dev> <399311.r2782414226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399311#discussion_r2053107578
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/1 b/1
> @@ -0,0 +1,51 @@
> [...]
> +
> +  dependencies = [
> +    importlib-metadata
> +    importlib-resources
> +  ];
> +
> +  checkInputs = [
> +    pytest

Use pytestcheckhook
