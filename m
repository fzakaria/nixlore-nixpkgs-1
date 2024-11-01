From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] agorakit: init at 1.9.2
Date: Fri, 01 Nov 2024 17:59:07 +0000
Message-ID: <345014.rc1826133696@nixpkgs.nixlore.dev>
In-Reply-To: <345014.patch.7e10cc6d365d@nixpkgs.nixlore.dev>
References: <345014@nixpkgs.nixlore.dev> <345014.patch.7e10cc6d365d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345014#discussion_r1826133696
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/agorakit/package.nix b/pkgs/by-name/ag/agorakit/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  vendorHash = "sha256-5ypBA9Qb8jHzAtvNBHkJfsLIf3Pfw1LvYmHP/hED2ig=";
> +  composerStrictValidation = false;
> +
> +  meta = with lib; {
> +    description = "AgoraKit is web-based, open-source groupware for citizens' initiatives. By creating collaborative groups, people can discuss topics, organize events, store files and keep everyone updated as needed. AgoraKit is a forum, calendar, file manager and email notifier.";
> +    homepage = "https://github.com/agorakit/agorakit";
> +    license = licenses.agpl3Only;
> +    platforms = platforms.all;

```suggestion
  meta = {
    description = "Web-based, open-source groupware";
    longDescription = "AgoraKit is web-based, open-source groupware for citizens' initiatives. By creating collaborative groups, people can discuss topics, organize events, store files and keep everyone updated as needed. AgoraKit is a forum, calendar, file manager and email notifier.";
    homepage = "https://github.com/agorakit/agorakit";
    license = lib.licenses.agpl3Only;
    platforms = lib.platforms.all;
```
