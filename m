From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add option addMimeTypes
Date: Thu, 26 Sep 2024 16:58:21 +0000
Message-ID: <341414.c2377480667@nixpkgs.nixlore.dev>
In-Reply-To: <341414@nixpkgs.nixlore.dev>
References: <341414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341414#issuecomment-2377480667
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed parametr 'addMimeTypes'.

> A common use case I see is that one would like to keep the default mime-types, but add one or two additional file types.

Сould try using an variant like this. Tested it, it works.
```
  commonHttpConfig = ''
    types {
      foo/qux lux;
    }
  '';
```

I don't know any other simple options for changing mime-types yet.
