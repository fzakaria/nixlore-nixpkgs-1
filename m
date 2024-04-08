From: "Peefy" <Peefy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kcl-cli: init at 0.8.5
Date: Mon, 08 Apr 2024 09:58:03 +0000
Message-ID: <302488.rc1555555454@nixpkgs.nixlore.dev>
In-Reply-To: <302488.rc1555548309@nixpkgs.nixlore.dev>
References: <302488@nixpkgs.nixlore.dev> <302488.rc1555548309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302488#discussion_r1555555454
X-GitHub-Login: Peefy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kcl-cli/package.nix b/pkgs/by-name/kc/kcl-cli/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  meta = with lib; {
> +    description = "A command line interface for KCL programming language";
> +    homepage = "https://github.com/kcl-lang/cli";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ peefy ];
> +    mainProgram = "cli";
> +  };
> +})

Thank you very much for your kind help. I have updated it. ❤️
