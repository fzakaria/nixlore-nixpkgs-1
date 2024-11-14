From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turnon: init at 1.6.1
Date: Thu, 14 Nov 2024 08:50:15 +0000
Message-ID: <350284.c2475751961@nixpkgs.nixlore.dev>
In-Reply-To: <350284@nixpkgs.nixlore.dev>
References: <350284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350284#issuecomment-2475751961
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On darwin:

```
  /nix/store/x7vmvjzvymrv7yrvv5n2c60d219q2m1z-apple-sdk-10.15.6/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/stdlib.h:181:5: error: 'TARGET_OS_EMBEDDED' is not defined, evaluates to 0 [-Werror,-Wundef-prefix=TARGET_OS_]
  #if TARGET_OS_EMBEDDED
      ^
```

Will take a look later. Or you can mark broken on darwin.
