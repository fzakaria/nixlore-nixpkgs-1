From: "Arguggi" <Arguggi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package jetbrains.idea-community installs wrong version
Date: Fri, 31 May 2024 17:07:30 +0000
Message-ID: <281648.c2142663877@nixpkgs.nixlore.dev>
In-Reply-To: <281648@nixpkgs.nixlore.dev>
References: <281648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281648#issuecomment-2142663877
X-GitHub-Login: Arguggi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@h7x4 I'm actually having the same issue, now with version `2023.3.2` showing up instead of the intended `2024.1.1`
```
> nix-shell -p jetbrains.idea-community -I nixpkgs=https://github.com/nixos/nixpkgs/archive/nixpkgs-unstable.tar.gz
[nix-shell:~]$ which idea-community
/nix/store/ll93s0g80bbf7pbkqk6ca30dglazpg0w-idea-community-2024.1.1/bin/idea-community
[nix-shell:~]$ idea-community --version
OpenJDK 64-Bit Server VM warning: Archived non-system classes are disabled because the java.system.class.loader property is specified (value = "com.intellij.util.lang.PathClassLoader"). To use archived non-system classes, this property must not be set
CompileCommand: exclude com/intellij/openapi/vfs/impl/FilePartNodeRoot.trieDescend bool exclude = true
IntelliJ IDEA 2023.3.2 (Community Edition)
Build #IC-233.13135.103
```
Not sure if I messed something up somehow, but this happens both on nixos pc and a different ubuntu laptop.
