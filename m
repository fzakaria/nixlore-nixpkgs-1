From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imgkit: init at 1.2.3
Date: Tue, 29 Oct 2024 22:19:29 +0000
Message-ID: <300145.rc1821598703@nixpkgs.nixlore.dev>
In-Reply-To: <300145.patch.39c135b14551@nixpkgs.nixlore.dev>
References: <300145@nixpkgs.nixlore.dev> <300145.patch.39c135b14551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300145#discussion_r1821598703
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imgkit/default.nix b/pkgs/development/python-modules/imgkit/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  pyproject = true;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/jarrekk/imgkit";
> +    description = "Wkhtmltopdf python wrapper to convert html to image using the webkit rendering engine and qt";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ twitchy0 ];
> +  };

```suggestion
  meta = {
    homepage = "https://github.com/jarrekk/imgkit";
    description = "Wkhtmltopdf Python wrapper to convert HTML to image using WebKit";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ twitchy0 ];
  };
```
