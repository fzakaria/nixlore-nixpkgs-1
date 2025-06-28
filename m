From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] voikko-fi: init at 2.5
Date: Sat, 28 Jun 2025 12:54:33 +0000
Message-ID: <420749.rc2173234396@nixpkgs.nixlore.dev>
In-Reply-To: <420749.patch.ad4549120b4a@nixpkgs.nixlore.dev>
References: <420749@nixpkgs.nixlore.dev> <420749.patch.ad4549120b4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420749#discussion_r2173234396
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voikko-fi/package.nix b/pkgs/by-name/vo/voikko-fi/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://voikko.puimula.org";
> +    description = "Description of Finnish morphology written for libvoikko";
> +    license = licenses.lgpl21Plus;
> +    maintainers = with maintainers; [ lajp ];
> +    platforms = platforms.unix;
> +  };

```suggestion
  meta = {
    homepage = "https://voikko.puimula.org";
    description = "Description of Finnish morphology written for libvoikko";
    license = lib.licenses.lgpl21Plus;
    maintainers = with lib.maintainers; [ lajp ];
    platforms = lib.platforms.unix;
  };
```
