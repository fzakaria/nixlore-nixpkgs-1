From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aider-chat: init at 0.50.0 + python3Packages.pypager: init at 3.0.1
Date: Tue, 02 Jul 2024 02:34:39 +0000
Message-ID: <323927.rc1661737813@nixpkgs.nixlore.dev>
In-Reply-To: <323927.rc1661736820@nixpkgs.nixlore.dev>
References: <323927@nixpkgs.nixlore.dev> <323927.rc1661736820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323927#discussion_r1661737813
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/llm/aider/default.nix b/pkgs/tools/llm/aider/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "aider is AI pair programming in your terminal";
> +    homepage = "https://github.com/paul-gauthier/aider";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ taha-yassine ];

also, please set `meta.mainProgram`
