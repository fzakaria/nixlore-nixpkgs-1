From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-headers: build using ninja to fix `gcc-14` compatibility
Date: Fri, 06 Sep 2024 20:07:14 +0000
Message-ID: <340013.c2334736808@nixpkgs.nixlore.dev>
In-Reply-To: <340013@nixpkgs.nixlore.dev>
References: <340013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340013#issuecomment-2334736808
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the comment

```diff
+  # Adding `ninja` here to enable Ninja backend. Otherwise on gcc-14 or
+  # later the build fails as:
+  #   modules are not supported by this generator: Unix Makefiles
```
