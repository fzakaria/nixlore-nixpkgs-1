From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmj2: init at 2.5.2-unstable-2023-06-27
Date: Tue, 07 Nov 2023 20:40:59 +0000
Message-ID: <265991.rc1385539010@nixpkgs.nixlore.dev>
In-Reply-To: <265991.r1718691965@nixpkgs.nixlore.dev>
References: <265991@nixpkgs.nixlore.dev> <265991.r1718691965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265991#discussion_r1385539010
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/mmj2/default.nix b/pkgs/applications/editors/mmj2/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    install -Dm744 mmj2jar/$pname $bin
> +    wrapProgram $bin \
> +      --set MMJ2_JAR $jar \
> +      --set JAVA ${jre}/bin/java
> +  '';
> +
> +  meta = with lib; {
> +    description = "mmj2 GUI Proof Assistant for the Metamath project";

```suggestion
    description = "GUI Proof Assistant for the Metamath project";
```
