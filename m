From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] versitygw: init a 1.0.8
Date: Wed, 13 Nov 2024 02:28:52 +0000
Message-ID: <355413.rc1839286308@nixpkgs.nixlore.dev>
In-Reply-To: <355413.patch.6c69ff0fec26@nixpkgs.nixlore.dev>
References: <355413@nixpkgs.nixlore.dev> <355413.patch.6c69ff0fec26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355413#discussion_r1839286308
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/versitygw/package.nix b/pkgs/by-name/ve/versitygw/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  meta = {
> +    description = "versity s3 gateway";
> +    homepage = "https://github.com/versity/versitygw";
> +    changelog = "https://github.com/versity/versitygw/releases/tag/v${version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ genga898 ];
> +    mainProgram = "versitygw";
> +

```suggestion
```
