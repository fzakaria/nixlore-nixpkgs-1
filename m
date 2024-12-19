From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noita-entangled-worlds: init at 0.32.5
Date: Thu, 19 Dec 2024 11:04:10 +0000
Message-ID: <365769.rc1891626750@nixpkgs.nixlore.dev>
In-Reply-To: <365769.patch.baeba6e0bd55@nixpkgs.nixlore.dev>
References: <365769@nixpkgs.nixlore.dev> <365769.patch.baeba6e0bd55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365769#discussion_r1891626750
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noita-entangled-worlds/package.nix b/pkgs/by-name/no/noita-entangled-worlds/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/IntQuant/noita_entangled_worlds/releases/tag/v${finalAttrs.version}";
> +    description = "Noita Entangled Worlds - Prebuilt binary for Linux";
> +    homepage = "https://github.com/IntQuant/noita_entangled_worlds";
> +    license = licenses.mit;

```suggestion
    license = with lib.licenses; [ asl20 mit ];
```
https://github.com/IntQuant/noita_entangled_worlds/blob/master/LICENSE-APACHE
https://github.com/IntQuant/noita_entangled_worlds/commit/13dcb9da6fce94709a5cf95928a13eeb9265452a
