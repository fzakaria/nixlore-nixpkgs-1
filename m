From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ossia-score: init at 3.2.3
Date: Mon, 10 Jun 2024 08:19:59 +0000
Message-ID: <315409.rc1632804798@nixpkgs.nixlore.dev>
In-Reply-To: <315409.rc1632405128@nixpkgs.nixlore.dev>
References: <315409@nixpkgs.nixlore.dev> <315409.rc1632405128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315409#discussion_r1632804798
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/ossia-score/package.nix b/pkgs/by-name/os/ossia-score/package.nix
> @@ -130,7 +130,7 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "https://ossia.io/score/about.html";
>      description = "A sequencer for audio-visual artists, designed to enable the creation of interactive shows, museum installations, intermedia digital artworks, interactive music and more";
>      # TODO: this should work for darwin too
> -    platforms = platforms.linux;
> +    platforms = "x86_64-linux";

Oh right sorry, it's supposed to be a list:

```nix
    platforms = [ "x86_64-linux" ];
```
