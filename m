From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hoppscotch: init at 23.12.1
Date: Thu, 16 Nov 2023 10:38:20 +0000
Message-ID: <267858.rc1395498217@nixpkgs.nixlore.dev>
In-Reply-To: <267858.rc1395496471@nixpkgs.nixlore.dev>
References: <267858@nixpkgs.nixlore.dev> <267858.rc1395496471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267858#discussion_r1395498217
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/hoppscotch/bin.nix b/pkgs/development/web/hoppscotch/bin.nix
> @@ -0,0 +1,61 @@
> [...]
> +    '';
> +    homepage = "https://hoppscotch.com";
> +    downloadPage = "https://hoppscotch.com/downloads";
> +    changelog = "https://hoppscotch.com/changelog";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ getpsyched ];
> +    mainProgram = pname;
> +    platforms = platforms.all;

Oops, my bad. I incorrectly assumed the AppImage to be platform agnostic. Pushing a fix real quick.
