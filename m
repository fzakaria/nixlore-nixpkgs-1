From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] objection: init at 1.11.0-unstable-2024-09-13
Date: Fri, 01 Nov 2024 18:26:36 +0000
Message-ID: <347930.rc1826160279@nixpkgs.nixlore.dev>
In-Reply-To: <347930.patch.8f2eb9bab855@nixpkgs.nixlore.dev>
References: <347930@nixpkgs.nixlore.dev> <347930.patch.8f2eb9bab855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347930#discussion_r1826160279
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/objection/package.nix b/pkgs/by-name/ob/objection/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    litecli
> +  ];
> +
> +  meta = with lib; {
> +    description = "Runtime mobile exploration toolkit, powered by Frida";
> +    homepage = "https://github.com/sensepost/objection";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ exploitoverload ];

```suggestion
  meta = {
    description = "Runtime mobile exploration toolkit, powered by Frida";
    homepage = "https://github.com/sensepost/objection";
    license = lib.licenses.gpl3;
    maintainers = with lib.maintainers; [ exploitoverload ];
```
