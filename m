From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.loguru-logging-intercept: init at 0.1.4
Date: Wed, 05 Jun 2024 06:29:43 +0000
Message-ID: <317359.rc1627053630@nixpkgs.nixlore.dev>
In-Reply-To: <317359.patch.5219bcedc3ac@nixpkgs.nixlore.dev>
References: <317359@nixpkgs.nixlore.dev> <317359.patch.5219bcedc3ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317359#discussion_r1627053630
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/loguru-logging-intercept/default.nix b/pkgs/development/python-modules/loguru-logging-intercept/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  pythonImportsCheck = ["loguru_logging_intercept"];
> +
> +  meta = with lib; {
> +    description = "Language Server for Make(file)";
> +    license = licenses.mit;
> +    homepage = "https://github.com/MatthewScholefield/loguru-logging-intercept";
> +    maintainers = with maintainers; [sigmanificient];

This doesn't comply with RFC 0166.

I guess you are using `alejandra`. It's better to use `nixfmt-rfc-style` for PRs to Nixpkgs.
