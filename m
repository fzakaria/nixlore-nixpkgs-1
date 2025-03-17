From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llm-gemini: init at 0.15
Date: Mon, 17 Mar 2025 17:25:10 +0000
Message-ID: <390715.rc1999291350@nixpkgs.nixlore.dev>
In-Reply-To: <390715.rc1999287536@nixpkgs.nixlore.dev>
References: <390715@nixpkgs.nixlore.dev> <390715.rc1999287536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390715#discussion_r1999291350
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llm-gemini/default.nix b/pkgs/development/python-modules/llm-gemini/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  '';
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-recording
> +    pytest-asyncio
> +    nest-asyncio
> +  ];

@GaetanLepage always teaching me new things! I think #387600 could probably use this as well.
