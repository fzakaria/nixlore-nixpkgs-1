From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [24.11] electron-{source,bin,chromedriver}: 33.4.3 -> 33.4.5, 34.3.2 -> 34.3.3
Date: Sat, 15 Mar 2025 14:32:07 +0000
Message-ID: <390123.c2726645845@nixpkgs.nixlore.dev>
In-Reply-To: <390123@nixpkgs.nixlore.dev>
References: <390123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390123#issuecomment-2726645845
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only actual difference seems to be

It seems #389200, specifically [electron-source.electron_33: 33.4.2 -> 33.4.3](https://github.com/nixos/nixpkgs/commit/8d908db203711582b52ce8a93d089bbd0c5f2458) contained a mistake where it included the src bump, but kept the old version number
