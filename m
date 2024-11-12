From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gollama: init at 1.27.17
Date: Tue, 12 Nov 2024 19:58:50 +0000
Message-ID: <355405.rc1838696140@nixpkgs.nixlore.dev>
In-Reply-To: <355405.rc1838692588@nixpkgs.nixlore.dev>
References: <355405@nixpkgs.nixlore.dev> <355405.rc1838692588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355405#discussion_r1838696140
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gollama/package.nix b/pkgs/by-name/go/gollama/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  meta = {
> +    description = "Go manage your Ollama models";
> +    homepage = "https://github.com/sammcj/gollama";
> +    changelog = "https://github.com/sammcj/gollama/releases/tag/v${version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ genga898 ];
> +    mainProgram = "gollama";

It's not a must for them to be included, it shows all platforms by default
