From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cast-text: init at 0.1.3
Date: Sat, 01 Feb 2025 20:31:32 +0000
Message-ID: <375981.rc1938340756@nixpkgs.nixlore.dev>
In-Reply-To: <375981.patch.83286bcd31f7@nixpkgs.nixlore.dev>
References: <375981@nixpkgs.nixlore.dev> <375981.patch.83286bcd31f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375981#discussion_r1938340756
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cast-text/package.nix b/pkgs/by-name/ca/cast-text/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +    hash = "sha256-PU0haunPF2iAHehRT76wHXsdv5oWiBH7xVJUkQbr4QU=";
> +  };
> +
> +  vendorHash = "sha256-rTrV8qzGHNNC8wTLJVerOHwFjjCGQmVuHOnBJxuYMAk=";
> +
> +  meta = {
> +    description = "Zero latency, easy-to-use full-text news terminal reader";
> +    homepage = "https://github.com/piqoni/cast-text";

add mainProgram and changelog please.
