From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osm2world: init at unstable-2024-02-25
Date: Sun, 07 Apr 2024 17:00:09 +0000
Message-ID: <302303.rc1555011105@nixpkgs.nixlore.dev>
In-Reply-To: <302303.patch.ebe36620c624@nixpkgs.nixlore.dev>
References: <302303@nixpkgs.nixlore.dev> <302303.patch.ebe36620c624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302303#discussion_r1555011105
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osm2world/package.nix b/pkgs/by-name/os/osm2world/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +, jogl, libXxf86vm, libGL, jre, jdk17 }:
> +
> +let
> +  mavenJdk17 = maven.override {
> +    jdk = jdk17;
> +  };
> +in mavenJdk17.buildMavenPackage {
> +

```suggestion
```
