From: "Hannes1909" <Hannes1909@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskellPackages.unordered-containers checks are freezing
Date: Thu, 17 Oct 2024 17:45:51 +0000
Message-ID: <349053.c2420137458@nixpkgs.nixlore.dev>
In-Reply-To: <349053@nixpkgs.nixlore.dev>
References: <349053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349053#issuecomment-2420137458
X-GitHub-Login: Hannes1909
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm, unordered-container tests did hang for me at:

```
Test suite unordered-containers-tests: RUNNING...
All
  Properties
    Data.HashMap.Lazy
      instances
        Eq
```

Disabling obs-vkcapture in home-manager did the trick. Thanks!
