From: "langsjo" <langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: wuimg
Date: Mon, 12 May 2025 16:13:45 +0000
Message-ID: <405934.c2873179699@nixpkgs.nixlore.dev>
In-Reply-To: <405934@nixpkgs.nixlore.dev>
References: <405934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405934#issuecomment-2873179699
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think you need to have extra options to enable/disable features for nixpkgs, but if you want to add them you can. It would be up to you if you want to add them as the maintainer, and if you're willing to maintain it then you can add extra options. 

Also don't worry if it works/doesn't work on Darwin, when you make a PR hydra will try to compile it and you'll see if it works. If it doesn't, you can try and make fixes based off the build log or mark it broken for Darwin. Better to have a package work for some architecture than none at all

The people reviewing the PR will also know more, so you'll probably get better feedback there
