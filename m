From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sou: init at 0.2.0
Date: Fri, 04 Apr 2025 19:41:53 +0000
Message-ID: <395190.rc2029347351@nixpkgs.nixlore.dev>
In-Reply-To: <395190.rc2029325695@nixpkgs.nixlore.dev>
References: <395190@nixpkgs.nixlore.dev> <395190.rc2029325695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395190#discussion_r2029347351
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sou/package.nix b/pkgs/by-name/so/sou/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  vendorHash = "sha256-6kgiZx/g1PA7R50z7noG+ql+S9wSgTuVTkY5DIqeJHY=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X=main.version=${finalAttrs.version}"
> +  ];
> +

Didn’t know about the install checker `versionCheckHook`, thanks for making me aware of it.

Nice addition for the updateScript.

Thanks for reviewing!
