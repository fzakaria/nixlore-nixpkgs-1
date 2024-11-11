From: "koiuo" <koiuo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.spotifyd.settings` generates invalid config
Date: Mon, 11 Nov 2024 00:27:24 +0000
Message-ID: <354828.c2467015035@nixpkgs.nixlore.dev>
In-Reply-To: <354828@nixpkgs.nixlore.dev>
References: <354828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354828#issuecomment-2467015035
X-GitHub-Login: koiuo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad, I missed in the docs, that one must set properties inside the attrset `global` 

i.e.
```
services.spotifyd.settings = {
  global = {
    ...
  }
}
```

Closing this
