From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature Request: localized meta
Date: Fri, 06 Jun 2025 20:28:41 +0000
Message-ID: <414570.c2950723360@nixpkgs.nixlore.dev>
In-Reply-To: <414570@nixpkgs.nixlore.dev>
References: <414570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414570#issuecomment-2950723360
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Localization in general in Nixpkgs is a mess... I suppose we could introduce a mechanism just for derivations first, and then extend it to modules, error messages, docs, etc. 

Perhaps we could allow each field in meta to become an attrset with the different languages' locale code as the key, somewhat similar to how localizations are handled in desktop files?

```nix
description = {
  en_US = "Sample package";
  zh_CN = "软件包样例";
  de_DE = "Paketmuster";
};
```
