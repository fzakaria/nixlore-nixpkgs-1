From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dnf-plugins-core: init at 4.4.3
Date: Sat, 23 Dec 2023 18:05:06 +0000
Message-ID: <272997.c1868342925@nixpkgs.nixlore.dev>
In-Reply-To: <272997@nixpkgs.nixlore.dev>
References: <272997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272997#issuecomment-1868342925
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review would discover it if it didn't use the ofborg eval
```
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f . -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta  | grep -E 'attrPath=".*dnf'
  <item attrPath="dnf-plugins-core" name="dnf-plugins-core-4.4.3" outputName="out" pname="dnf-plugins-core" system="x86_64-linux" version="4.4.3">
  <item attrPath="dnf4" name="dnf4-4.18.2" outputName="out" pname="dnf4" system="x86_64-linux" version="4.18.2">
  <item attrPath="dnf5" name="dnf5-5.1.8" outputName="out" pname="dnf5" system="x86_64-linux" version="5.1.8">
  <item attrPath="ifdnfc" name="ifdnfc-2016-03-01" outputName="out" pname="ifdnfc" system="x86_64-linux" version="2016-03-01">
  <item attrPath="python310Packages.libdnf" name="libdnf-0.72.0" outputName="py" pname="libdnf" system="x86_64-linux" version="0.72.0">
  <item attrPath="libdnf" name="libdnf-0.72.0" outputName="out" pname="libdnf" system="x86_64-linux" version="0.72.0">
  <item attrPath="python311Packages.libdnf" name="libdnf-0.72.0" outputName="py" pname="libdnf" system="x86_64-linux" version="0.72.0">
  <item attrPath="microdnf" name="microdnf-3.10.0" outputName="out" pname="microdnf" system="x86_64-linux" version="3.10.0">
  <item attrPath="python310Packages.dnf-plugins-core" name="python3.10-dnf-plugins-core-4.4.3" outputName="out" pname="python3.10-dnf-plugins-core" system="x86_64-linux" version="4.4.3">
  <item attrPath="python310Packages.dnf4" name="python3.10-dnf4-4.18.2" outputName="out" pname="python3.10-dnf4" system="x86_64-linux" version="4.18.2">
  <item attrPath="python310Packages.dnfile" name="python3.10-dnfile-0.14.1" outputName="out" pname="python3.10-dnfile" system="x86_64-linux" version="0.14.1">
  <item attrPath="python311Packages.dnf-plugins-core" name="python3.11-dnf-plugins-core-4.4.3" outputName="out" pname="python3.11-dnf-plugins-core" system="x86_64-linux" version="4.4.3">
  <item attrPath="python311Packages.dnf4" name="python3.11-dnf4-4.18.2" outputName="out" pname="python3.11-dnf4" system="x86_64-linux" version="4.18.2">
  <item attrPath="python311Packages.dnfile" name="python3.11-dnfile-0.14.1" outputName="out" pname="python3.11-dnfile" system="x86_64-linux" version="0.14.1">
  <item attrPath="vimPlugins.mkdnflow-nvim" name="vimplugin-mkdnflow.nvim-2023-11-28" outputName="out" pname="vimplugin-mkdnflow.nvim" system="x86_64-linux" version="2023-11-28">
```
Should also show up on search.nixos.com.
