From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skia: init at 124-unstable-2024-05-22
Date: Thu, 11 Jul 2024 19:11:05 +0000
Message-ID: <325871.c2223696306@nixpkgs.nixlore.dev>
In-Reply-To: <325871@nixpkgs.nixlore.dev>
References: <325871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325871#issuecomment-2223696306
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin x86_64 also fails:

```
../include/private/base/SkTArray.h:523:49: error: no matching function for call to 'min'
    static constexpr int kMaxCapacity = SkToInt(std::min(SIZE_MAX / sizeof(T), (size_t)INT_MAX));
                                                ^~~~~~~~
```

I marked both as broken.
