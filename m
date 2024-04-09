From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cling: cleanup, fix runtime error
Date: Tue, 09 Apr 2024 09:14:51 +0000
Message-ID: <302749.r1988535545@nixpkgs.nixlore.dev>
In-Reply-To: <302749@nixpkgs.nixlore.dev>
References: <302749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302749#pullrequestreview-1988535545
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me, thanks for cleaning up!

I'm a little surprised that it's working with `useLLVMLibcxx` on Darwin. Did you try executing some code? FWIW I like to run the following as a smoke check:
```
#include <iostream>
std::cout << "hi" << std::endl;
```

Reviewed-by: thomasjm <thomasjm@users.noreply.github.com>
