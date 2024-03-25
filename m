From: "ok-nick" <ok-nick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] c2patool: init at 0.8.2
Date: Mon, 25 Mar 2024 20:03:52 +0000
Message-ID: <292020.rc1538167878@nixpkgs.nixlore.dev>
In-Reply-To: <292020.rc1538160567@nixpkgs.nixlore.dev>
References: <292020@nixpkgs.nixlore.dev> <292020.rc1538160567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292020#discussion_r1538167878
X-GitHub-Login: ok-nick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/linearmouse/default.nix b/pkgs/os-specific/darwin/linearmouse/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "The mouse and trackpad utility for Mac";
> +    homepage = "https://github.com/linearmouse/linearmouse";
> +    license = lib.licenses.mit;
> +    mainProgram = "LinearMouse";
> +    maintainers = [];

Removing this package now, accidentally branched off my other PR
