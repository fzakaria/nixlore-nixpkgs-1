From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victorialogs: 1.24.0 -> 1.25.0
Date: Tue, 08 Jul 2025 15:02:57 +0000
Message-ID: <423260.rc2192770002@nixpkgs.nixlore.dev>
In-Reply-To: <423260.rc2191578215@nixpkgs.nixlore.dev>
References: <423260@nixpkgs.nixlore.dev> <423260.rc2191578215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423260#discussion_r2192770002
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/victorialogs/package.nix b/pkgs/by-name/vi/victorialogs/package.nix
> @@ -28,31 +28,12 @@ buildGoModule (finalAttrs: {
> [...]
> -      --replace-fail "time.NewTimer(30 " "time.NewTimer(120 " \
> -      --replace-fail "time.NewTimer(time.Second * 10)" "time.NewTimer(time.Second * 120)" \
> -  '';
> -
>    ldflags = [
>      "-s"
>      "-w"
>      "-X github.com/VictoriaMetrics/VictoriaMetrics/lib/buildinfo.Version=${finalAttrs.version}"

> Tho if you strongly ask for that

I don't. If it's reported wrong, a fix/workaround is fine
