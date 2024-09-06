From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exificient: init at 1.0.7
Date: Fri, 06 Sep 2024 08:02:31 +0000
Message-ID: <339922.rc1746677756@nixpkgs.nixlore.dev>
In-Reply-To: <339922.patch.07b25b3c67e2@nixpkgs.nixlore.dev>
References: <339922@nixpkgs.nixlore.dev> <339922.patch.07b25b3c67e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339922#discussion_r1746677756
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exificient/package.nix b/pkgs/by-name/ex/exificient/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    install -Dm644 target/exificient-jar-with-dependencies.jar $out/share/exificient
> +
> +    makeWrapper ${jre}/bin/java $out/bin/exificient \
> +    --add-flags "-classpath $out/share/exificient/exificient-jar-with-dependencies.jar com.siemens.ct.exi.main.cmd.EXIficientCMD"
> +  '';
> +
> +  meta = {
> +    description = "Java Implementation of EXI - command line tool.";

```suggestion
    description = "Java implementation of the W3C Efficient Extensible Interchange (EXI) format specification";
```
