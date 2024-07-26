From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phylactery: 0.1.2 -> 0.2.0
Date: Fri, 26 Jul 2024 04:50:59 +0000
Message-ID: <327979.rc1692509140@nixpkgs.nixlore.dev>
In-Reply-To: <327979.rc1685552401@nixpkgs.nixlore.dev>
References: <327979@nixpkgs.nixlore.dev> <327979.rc1685552401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327979#discussion_r1692509140
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/phylactery/default.nix b/pkgs/servers/web-apps/phylactery/default.nix
> @@ -1,30 +1,24 @@
> [...]
>  
>    passthru.tests.phylactery = nixosTests.phylactery;
>  
>    meta = with lib; {
>      description = "Old school comic web server";
>      mainProgram = "phylactery";
> -    homepage = "https://git.sr.ht/~cnx/phylactery";
> +    homepage = "https://trong.loang.net/phylactery";

Thanks, incorporated!
