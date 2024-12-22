From: "owenstake" <owenstake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openvino
Date: Sun, 22 Dec 2024 05:24:29 +0000
Message-ID: <282124.c2558336459@nixpkgs.nixlore.dev>
In-Reply-To: <282124@nixpkgs.nixlore.dev>
References: <282124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282124#issuecomment-2558336459
X-GitHub-Login: owenstake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to add the this
```c
#include <cstdint>
```
