From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: 17.0.6 -> 18.1.5 on Linux
Date: Mon, 20 May 2024 06:42:29 +0000
Message-ID: <312981.c2119776590@nixpkgs.nixlore.dev>
In-Reply-To: <312981@nixpkgs.nixlore.dev>
References: <312981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312981#issuecomment-2119776590
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tried a `nixpkgs-review` (big mistake with all the `nix log` errors) and a lot of packages are borked on `aarch64-linux`.
> 
> ```
> 900 packages marked as broken and skipped
> 23748 packages failed to build
> ```

That's a very surprisingly high number, especially considering most of my test builds were on aarch64-linux.  I often find nixpkgs-review struggles to handle and isn't very useful for builds that big, because it eats memory, causes huge CPU contention leading to test timeouts, etc.  Can you test a sample of the packages it reported broken and see if they actually are?
