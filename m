From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu-studio: move LICENSE.txt
Date: Wed, 03 Apr 2024 09:02:21 +0000
Message-ID: <300901.rc1549295975@nixpkgs.nixlore.dev>
In-Reply-To: <300901.patch.b64bb8112960@nixpkgs.nixlore.dev>
References: <300901@nixpkgs.nixlore.dev> <300901.patch.b64bb8112960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300901#discussion_r1549295975
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bambu-studio/default.nix b/pkgs/applications/misc/bambu-studio/default.nix
> @@ -166,6 +166,16 @@ stdenv.mkDerivation rec {
>      )
>    '';
>  
> +  # needed to prevent collisions between the LICENSE.txt files of
> +  # bambu-studio and orca-sliver.

```suggestion
  # bambu-studio and orca-slicer.
```
