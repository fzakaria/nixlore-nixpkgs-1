From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] namespaced-openvpn: init at 0.6.0
Date: Sun, 18 Feb 2024 17:31:43 +0000
Message-ID: <288887.rc1493811175@nixpkgs.nixlore.dev>
In-Reply-To: <288887.patch.b9f53fd551f9@nixpkgs.nixlore.dev>
References: <288887@nixpkgs.nixlore.dev> <288887.patch.b9f53fd551f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288887#discussion_r1493811175
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/namespaced-openvpn/default.nix b/pkgs/tools/networking/namespaced-openvpn/default.nix
> @@ -0,0 +1,57 @@
> +{ lib,
> +  fetchFromGitHub,
> +  buildPythonPackage,
> +  python3Packages,

```suggestion
```
that's unused
