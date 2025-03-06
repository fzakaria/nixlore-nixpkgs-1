From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] hydrus: 609 -> 612, move to by-name, fix on darwin
Date: Thu, 06 Mar 2025 15:48:50 +0000
Message-ID: <387547.c2704235569@nixpkgs.nixlore.dev>
In-Reply-To: <387547@nixpkgs.nixlore.dev>
References: <387547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387547#issuecomment-2704235569
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`elementsd` unstable fails with:
```
wallet/bdb.cpp:627:58: error: 'fs::copy_option' has not been declared
  627 |                     fs::copy_file(pathSrc, pathDest, fs::copy_option::overwrite_if_exists);
      |                                                          ^~~~~~~~~~~
```
