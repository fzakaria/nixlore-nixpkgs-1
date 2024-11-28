From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] visual-hexdiff: init at 0.0.53
Date: Thu, 28 Nov 2024 07:12:09 +0000
Message-ID: <327172.rc1861620630@nixpkgs.nixlore.dev>
In-Reply-To: <327172.patch.aef0614650a9@nixpkgs.nixlore.dev>
References: <327172@nixpkgs.nixlore.dev> <327172.patch.aef0614650a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327172#discussion_r1861620630
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/visual-hexdiff/package.nix b/pkgs/by-name/vi/visual-hexdiff/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Visual hexadecimal difference editor";
> +    homepage = "http://tboudet.free.fr/hexdiff/";
> +    license = licenses.wtfpl;
> +    maintainers = with maintainers; [ erictapen ];
> +    mainProgram = "hexdiff";
> +    platforms = platforms.all;

```suggestion
    platforms = platforms.unix;
```
Does not cross-compile for Windows :)
