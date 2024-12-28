From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodegen: init at 2.42.0
Date: Sat, 28 Dec 2024 18:31:18 +0000
Message-ID: <367199.rc1898963058@nixpkgs.nixlore.dev>
In-Reply-To: <367199.patch.a0d07c62c472@nixpkgs.nixlore.dev>
References: <367199@nixpkgs.nixlore.dev> <367199.patch.a0d07c62c472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367199#discussion_r1898963058
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xc/xcodegen/package.nix b/pkgs/by-name/xc/xcodegen/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    mkdir -p $out/bin
> +    cp "$(swiftpmBinPath)/${pname}" $out/bin/
> +  '';
> +
> +  meta = {
> +    description = "A Swift command line tool for generating your Xcode project";
> +    homepage = "https://github.com/yonaskolb/XcodeGen";
> +    license = lib.licenses.mit;

```suggestion
    homepage = "https://github.com/yonaskolb/XcodeGen";
    changelog = "https://github.com/yonaskolb/XcodeGen/blob/${version}/CHANGELOG.md";
    license = lib.licenses.mit;
```
