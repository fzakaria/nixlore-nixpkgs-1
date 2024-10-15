From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: ZLUDA
Date: Tue, 15 Oct 2024 00:48:40 +0000
Message-ID: <288392.c2412599619@nixpkgs.nixlore.dev>
In-Reply-To: <288392@nixpkgs.nixlore.dev>
References: <288392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288392#issuecomment-2412599619
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for commenting on a closed issue, but I got a new AMD motherboard for my laptop and wanted to give ZLUDA a try. From what I understand on the [new blog post](https://vosen.github.io/ZLUDA/blog/zludas-third-life/) of vosen, ZLUDA 3 was based on ROCm version 5. Version 6 is available in nixpkgs, but there have been some problems, especially since miopen has some issues #299156 and is not available in the cache (version 6.x.y) -> takes ages to compile. 

So to my question: should the current version of the package still use `rocmPackages` or should it be replaced with `rocmPackages_5`? I wanted to ask here instead of opening a new issue, but if isn't the right way, I can open one up :)
