From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-03-01
Date: Thu, 07 Mar 2024 10:06:01 +0000
Message-ID: <292500.r1922010386@nixpkgs.nixlore.dev>
In-Reply-To: <292500@nixpkgs.nixlore.dev>
References: <292500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292500#pullrequestreview-1922010386
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just about to open a PR for the `libheif` as well. Wouldn't this be easier:

```
  cmakeFlags = [
    "-DCMAKE_INSTALL_PREFIX=${placeholder "dev"}"
  ];
```
