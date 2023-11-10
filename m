From: "jcdickinson" <jcdickinson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] package ollama-bin added
Date: Fri, 10 Nov 2023 05:10:15 +0000
Message-ID: <266586.rc1388911100@nixpkgs.nixlore.dev>
In-Reply-To: <266586.patch.cb423704fe9f@nixpkgs.nixlore.dev>
References: <266586@nixpkgs.nixlore.dev> <266586.patch.cb423704fe9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266586#discussion_r1388911100
X-GitHub-Login: jcdickinson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ollama-bin/default.nix b/pkgs/tools/misc/ollama-bin/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    mkdir -p $out/bin
> +    install -m755 -D $src $out/bin/ollama
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://ollama.ai";
> +    description = "Get up and running with large language models, locally";
> +    platforms = platforms.linux;

the `maintainers` meta is required, even if empty.
