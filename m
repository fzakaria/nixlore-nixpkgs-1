From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] CoreFoundation: apply hook to correct platform
Date: Sun, 28 Jan 2024 00:40:14 +0000
Message-ID: <284288.c1913388456@nixpkgs.nixlore.dev>
In-Reply-To: <284288@nixpkgs.nixlore.dev>
References: <284288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284288#issuecomment-1913388456
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm it builds now:
```
$ nix build -f . pkgsCross.aarch64-multiplatform.aws-sdk-cpp --sandbox --print-out-paths
/nix/store/v90adv8gh2nd78lg3qjvw53d0ryr92vg-aws-sdk-cpp-aarch64-unknown-linux-gnu-1.11.207
```
