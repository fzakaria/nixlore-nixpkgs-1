From: "Astavie" <Astavie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zrythm: 1.0.0-beta.4.9.1 -> 1.0.0-rc.1
Date: Sun, 28 Apr 2024 10:19:54 +0000
Message-ID: <306959.rc1582078491@nixpkgs.nixlore.dev>
In-Reply-To: <306959.rc1581144353@nixpkgs.nixlore.dev>
References: <306959@nixpkgs.nixlore.dev> <306959.rc1581144353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306959#discussion_r1582078491
X-GitHub-Login: Astavie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/zrythm/default.nix b/pkgs/applications/audio/zrythm/default.nix
> @@ -61,48 +58,46 @@
>  , serd

according to the cmake `lilv` is also still required to compile, and `libyaml` is also required as ld will error if it isnt found
so i'm moving `lilv` to nativeBuildInputs and only removing `reproc`
