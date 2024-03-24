From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csv2md: init at 1.3.0
Date: Sun, 24 Mar 2024 18:56:50 +0000
Message-ID: <298707.rc1536886631@nixpkgs.nixlore.dev>
In-Reply-To: <298707.patch.53cec001a5e9@nixpkgs.nixlore.dev>
References: <298707@nixpkgs.nixlore.dev> <298707.patch.53cec001a5e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298707#discussion_r1536886631
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/csv2md/default.nix b/pkgs/development/python-modules/csv2md/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  pythonImportsCheck = [ "csv2md" ];
> +
> +  meta = {
> +    description = "Command line tool for converting CSV files into Markdown tables";
> +    homepage = "https://github.com/lzakharov/csv2md";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ t4ccer ];
> +    mainProgram = "csv2md";

Both a library and CLI tool
