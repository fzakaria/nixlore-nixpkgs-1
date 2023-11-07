From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dvb-apps: init at 1.1.1-unstable-2014-03-21
Date: Tue, 07 Nov 2023 17:50:41 +0000
Message-ID: <266108.rc1385319225@nixpkgs.nixlore.dev>
In-Reply-To: <266108@nixpkgs.nixlore.dev>
References: <266108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266108#discussion_r1385319225
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/dvb-apps/default.nix b/pkgs/applications/video/dvb-apps/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +, stdenv
> +, fetchurl
> +, perl
> +, fetchpatch
> +,
> +}:
> +stdenv.mkDerivation {
> +  name = "dvb-apps-3d43b280298c";

```suggestion
  pname = "dvb-apps";
  version = "3d43b280298c";
```

Is there a better version, however, like `1.1.1.20140321` from Gentoo?
