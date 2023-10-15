From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: R colorout
Date: Sun, 15 Oct 2023 19:15:23 +0000
Message-ID: <261260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261260
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

> colorout is an R package that colorizes R output when running in a Unix
> (e.g. Linux and OS X) terminal emulator


A few notes as of why it's not on CRAN nor `rPackages`:

> The package cannot be on CRAN because it changes code already loaded
> by R and this is prohibited by the CRAN Repository Policy. The package
> replaces the functions that output results and messages to R Console,
> and this is necessary because we cannot colorize the output without
> replacing these functions.
> 
> Because the package is not on CRAN, it is better to load it with
> require() rather than library() to avoid error in your ~/.Rprofile
> after upgrading R.


**Metadata**

* homepage URL: https://github.com/jalvesaq/colorout
* source URL: https://github.com/jalvesaq/colorout
* license: unknown
* platforms: unix, linux, darwin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/261260
