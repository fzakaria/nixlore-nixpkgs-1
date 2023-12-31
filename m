From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add YourKit-JavaProfiler
Date: Sun, 31 Dec 2023 10:55:35 +0000
Message-ID: <277811.rc1438863990@nixpkgs.nixlore.dev>
In-Reply-To: <277811.patch.9b6920dedf22@nixpkgs.nixlore.dev>
References: <277811@nixpkgs.nixlore.dev> <277811.patch.9b6920dedf22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277811#discussion_r1438863990
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yourkit-java/default.nix b/pkgs/development/tools/yourkit-java/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    mkdir -p $out
> +    sed -i -e 's|JAVA_EXE="$YD/jre64/bin/java"|JAVA_EXE=${jdk17}/bin/java|' bin/profiler.sh
> +    cp -pr bin lib license.html license-redist.txt probes samples $out
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://www.yourkit.com";

```suggestion
    homepage = "https://www.yourkit.com";
    changelog = "https://www.yourkit.com/changes/";
```
