From: "yisraeldov" <yisraeldov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-12-20
Date: Thu, 18 Jan 2024 09:01:19 +0000
Message-ID: <275620.c1898061959@nixpkgs.nixlore.dev>
In-Reply-To: <275620@nixpkgs.nixlore.dev>
References: <275620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275620#issuecomment-1898061959
X-GitHub-Login: yisraeldov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @vcunat This merge breaks `libresprite` build 

found with 

```
git bisect start  --first-parent origin/master b0db08979c620fc3b774fdda88db0943d723eb59
git bisect run nix-build -A libresprite `pwd`
```
