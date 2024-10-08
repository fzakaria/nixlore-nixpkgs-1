From: "zimeg" <zimeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kamp: init at 0.2.1
Date: Tue, 08 Oct 2024 13:57:38 +0000
Message-ID: <347089.rc1791932575@nixpkgs.nixlore.dev>
In-Reply-To: <347089.rc1790396905@nixpkgs.nixlore.dev>
References: <347089@nixpkgs.nixlore.dev> <347089.rc1790396905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347089#discussion_r1791932575
X-GitHub-Login: zimeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/kamp/package.nix b/pkgs/tools/misc/kamp/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  cargoHash = "sha256-BnVV0UnXEebq1kbQvv8PkmntLK0BwrOcMxxIODpZrxc=";
> +
> +  postInstall = ''
> +    install scripts/* -Dt $out/bin
> +  '';
> +
> +  meta = {

Great call - I did not give a good suggestion here. Mentioning @erikeah here since the thread might be hidden.
