From: "tw-360vier" <tw-360vier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mermaid-cli not functional - possibly missing dependencies
Date: Thu, 10 Jul 2025 16:07:44 +0000
Message-ID: <335148.c3058075935@nixpkgs.nixlore.dev>
In-Reply-To: <335148@nixpkgs.nixlore.dev>
References: <335148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335148#issuecomment-3058075935
X-GitHub-Login: tw-360vier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as i can understand, it does not work on `aarch64-darwin` because chromium is not available on this platform.

It works when i provide my google-chrome binary manually:

```
PUPPETEER_EXECUTABLE_PATH=$(which google-chrome-stable) mmdc
```

I think it could be fixed by using the google-chrome package on `aarch64-darwin` instead of chromium, but that would make it unfree, wouldn't it?
