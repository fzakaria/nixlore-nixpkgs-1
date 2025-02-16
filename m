From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] relic: 8.1.1 -> 8.2.0
Date: Sun, 16 Feb 2025 01:42:49 +0000
Message-ID: <374824.c2661183907@nixpkgs.nixlore.dev>
In-Reply-To: <374824@nixpkgs.nixlore.dev>
References: <374824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374824#issuecomment-2661183907
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to repro the issue with sandbox=true on my Mac (macOS 15.3.1, AArch64) with Nix 2.24.12. Snippet of the error from my machine:

```
--- FAIL: TestCompress (0.00s)
panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted [recovered]
        panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted
```
