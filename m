From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rPackages.tesseract
Date: Wed, 13 Dec 2023 00:43:57 +0000
Message-ID: <271529.c1853087029@nixpkgs.nixlore.dev>
In-Reply-To: <271529@nixpkgs.nixlore.dev>
References: <271529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271529#issuecomment-1853087029
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a bug with pkg-config not including leptonica's cflags. I initially thought it was a problem with tesseract, but it doesn't seem to be as tesseract.pc contains
```
Requires.private: lept
```
