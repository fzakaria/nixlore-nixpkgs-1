From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Midisnoop
Date: Thu, 03 Jul 2025 06:42:27 +0000
Message-ID: <421914.rc2181983780@nixpkgs.nixlore.dev>
In-Reply-To: <421914.patch.eebcaa95be02@nixpkgs.nixlore.dev>
References: <421914@nixpkgs.nixlore.dev> <421914.patch.eebcaa95be02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421914#discussion_r2181983780
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/midisnoop/default.nix b/pkgs/applications/audio/midisnoop/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    owner = "surfacepatterns";
> +    repo = "midisnoop";
> +    rev = "master"; # This 'master' branch has not been updated in a long time (latest commit bc30f60 from 11 years ago).
> +    sha256 = "sha256-XDpDfTq5sAHqeYk3j+HA9H0SGq5sawrLzdK2rqN9fv4="; # Will notify us if there is ever a change
> +  };
> +
> +  # This ensures the compiler finds RtMidi.h
> +  NIX_CFLAGS_COMPILE = "-I${pkgs.rtmidi}/include/rtmidi/";

```suggestion
```
Adding it to buildInputs is enough
