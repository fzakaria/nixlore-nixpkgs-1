From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmw: 0.9.1 -> 0.9.4, canfigger: init at 0.3.0
Date: Thu, 31 Oct 2024 13:21:54 +0000
Message-ID: <319544.rc1824446189@nixpkgs.nixlore.dev>
In-Reply-To: <319544.patch.c73ac9488224@nixpkgs.nixlore.dev>
References: <319544@nixpkgs.nixlore.dev> <319544.patch.c73ac9488224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319544#discussion_r1824446189
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/canfigger/package.nix b/pkgs/by-name/ca/canfigger/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  meta = with lib; {
> +    description = "A lightweight library designed to parse configuration files";
> +    homepage = "https://github.com/andy5995/canfigger";
> +    changelog = "https://github.com/andy5995/canfigger/blob/${src.rev}/ChangeLog.txt";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ iynaix ];
> +    mainProgram = "canfigger";
> +    platforms = platforms.all;

```suggestion
  meta = {
    description = "Lightweight library designed to parse configuration files";
    homepage = "https://github.com/andy5995/canfigger";
    changelog = "https://github.com/andy5995/canfigger/blob/${src.rev}/ChangeLog.txt";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ iynaix ];
    mainProgram = "canfigger";
    platforms = lib.platforms.all;
```
