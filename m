From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wush: init at 0.1.2
Date: Fri, 06 Sep 2024 08:12:19 +0000
Message-ID: <338382.rc1746689502@nixpkgs.nixlore.dev>
In-Reply-To: <338382.patch.3643aa216202@nixpkgs.nixlore.dev>
References: <338382@nixpkgs.nixlore.dev> <338382.patch.3643aa216202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338382#discussion_r1746689502
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wu/wush/package.nix b/pkgs/by-name/wu/wush/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  ldflags = [
> +    "-s -w -X main.version=${version}"
> +  ];
> +
> +  CGO_ENABLED = 0;
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
