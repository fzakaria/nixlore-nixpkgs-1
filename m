From: "summersamara" <summersamara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] visual-hexdiff: init at 0.0.53
Date: Sat, 23 Nov 2024 15:55:01 +0000
Message-ID: <327172.rc1855216589@nixpkgs.nixlore.dev>
In-Reply-To: <327172.rc1849806715@nixpkgs.nixlore.dev>
References: <327172@nixpkgs.nixlore.dev> <327172.rc1849806715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327172#discussion_r1855216589
X-GitHub-Login: summersamara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/visual-hexdiff/package.nix b/pkgs/by-name/vi/visual-hexdiff/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Visual hexadecimal difference editor";
> +    homepage = "http://tboudet.free.fr/hexdiff/";
> +    license = licenses.wtfpl;
> +    maintainers = with maintainers; [ erictapen ];
> +    mainProgram = "hexdiff";
> +    platforms = platforms.all;

@FliegendeWurst I pushed a change that might fix the issue
