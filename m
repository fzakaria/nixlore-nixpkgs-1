From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] DRAFT: mesa: 24.0.5 -> 24.1.0-rc1
Date: Thu, 25 Apr 2024 09:37:38 +0000
Message-ID: <306738.c2076774589@nixpkgs.nixlore.dev>
In-Reply-To: <306738@nixpkgs.nixlore.dev>
References: <306738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306738#issuecomment-2076774589
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Host machine cpu family: x86
Host machine cpu: i686
Checking for size of "void*" : 4 

meson.build:308:3: ERROR: Feature intel-rt cannot be enabled: Intel Ray Tracing is only supported on x86_64
```

so that means we're building a 32bit mesa?
