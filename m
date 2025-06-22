From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verso: init at 0-unstable-2025-06-15
Date: Sun, 22 Jun 2025 16:36:19 +0000
Message-ID: <418476.c2994308015@nixpkgs.nixlore.dev>
In-Reply-To: <418476@nixpkgs.nixlore.dev>
References: <418476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418476#issuecomment-2994308015
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: couldn't read `/build/verso-0-unstable-2025-06-15-vendor/net-0.0.1/../../resources/rippy.png`: No such file or directory (os error 2)
  --> /build/verso-0-unstable-2025-06-15-vendor/net-0.0.1/image_cache.rs:35:31
   |
35 | const FALLBACK_RIPPY: &[u8] = include_bytes!("../../resources/rippy.png");
```
Running into this error but the file exists in the src, so I'm not sure how to deal with this
