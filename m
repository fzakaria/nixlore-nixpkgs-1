From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] clash-{nyanpasu,verge-rev}: init
Date: Sat, 10 Feb 2024 14:05:29 +0000
Message-ID: <281360.rc1485124084@nixpkgs.nixlore.dev>
In-Reply-To: <281360.rc1485104764@nixpkgs.nixlore.dev>
References: <281360@nixpkgs.nixlore.dev> <281360.rc1485104764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281360#discussion_r1485124084
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-nyanpasu/package.nix b/pkgs/by-name/cl/clash-nyanpasu/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    mv usr/* $out
> +
> +    runHook postInstall
> +  '';
> +
> +  postFixup = "";
> +
> +  meta = old.meta // (with lib; {

> What I understand is the repo containing the license file can be plus, but if the author specifically states the version in the document and code, it is only. Is this statement right?

I'm not really familiar with licenses, maybe you can ask him through Twitter DMs?
https://github.com/zzzgydi says his Twitter is https://twitter.com/zzzgydi

There is also a Telegram account with the exact username and display name:
![image](https://github.com/NixOS/nixpkgs/assets/68757440/ebd3ad6c-0805-40d8-aec6-d5a337d5ea46)


(I don't use Twitter, but I think DMs are a thing.)

EDIT:

Forgot to mention, my Telegram account was limited and I cannot send DMs because Durov hate me, thats why I posted this msg instead of asking him directly :-/

![image](https://github.com/NixOS/nixpkgs/assets/68757440/82cf4060-32ef-4298-9223-05a3ad4e6fce)
