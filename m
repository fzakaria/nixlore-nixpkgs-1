From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: curl with `http3Support` enabled
Date: Sun, 31 Dec 2023 01:49:43 +0000
Message-ID: <277778.c1872646611@nixpkgs.nixlore.dev>
In-Reply-To: <277778@nixpkgs.nixlore.dev>
References: <277778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277778#issuecomment-1872646611
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@athre0z there is `curlHTTP3` attribute that builds on master

```
curlHTTP3 = curl.override {
    openssl = quictls;
    http3Support = true;
  };
```
