From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jack-link: init at 0.2.4
Date: Tue, 08 Jul 2025 21:27:55 +0000
Message-ID: <423607.rc2193473031@nixpkgs.nixlore.dev>
In-Reply-To: <423607.r2999146707@nixpkgs.nixlore.dev>
References: <423607@nixpkgs.nixlore.dev> <423607.r2999146707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423607#discussion_r2193473031
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/jack-link/default.nix b/pkgs/tools/audio/jack-link/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  buildInputs = [
> +    libjack2
> +  ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
