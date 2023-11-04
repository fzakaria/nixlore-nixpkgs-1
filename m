From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anyk: init at 3.26.0
Date: Sat, 04 Nov 2023 10:05:33 +0000
Message-ID: <265301.rc1382366941@nixpkgs.nixlore.dev>
In-Reply-To: <265301.r1713738784@nixpkgs.nixlore.dev>
References: <265301@nixpkgs.nixlore.dev> <265301.r1713738784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265301#discussion_r1382366941
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/anyk/default.nix b/pkgs/applications/misc/anyk/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Tool for filling forms for the Hungarian government,";
> +    homepage = "https://nav.gov.hu/nyomtatvanyok/letoltesek/nyomtatvanykitolto_programok/nyomtatvany_apeh/keretprogramok/javakitolto";
> +    license = licenses.unfree;
> +    maintainers = with maintainers; [ chpatrick ];
> +    platforms = platforms.all;

```suggestion
    platforms = openjdk.meta.platforms;
    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
```
