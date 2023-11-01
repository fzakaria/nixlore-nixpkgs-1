From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libaribcaption: init at 1.1.1
Date: Wed, 01 Nov 2023 01:44:40 +0000
Message-ID: <264675.rc1378313663@nixpkgs.nixlore.dev>
In-Reply-To: <264675.rc1378313254@nixpkgs.nixlore.dev>
References: <264675@nixpkgs.nixlore.dev> <264675.rc1378313254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264675#discussion_r1378313663
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libaribcaption/package.nix b/pkgs/by-name/li/libaribcaption/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Portable ARIB STD-B24 Caption Decoder/Renderer";
> +    homepage = "https://github.com/xqq/libaribcaption";
> +    changelog = "https://github.com/xqq/libaribcaption/releases/tag/${src.rev}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ chayleaf ];
> +    platforms = platforms.all;

`platforms.all` is what fontconfig uses, so I just went with that. Besides, it wouldn't be weird to embed libraries like this in wasm.
