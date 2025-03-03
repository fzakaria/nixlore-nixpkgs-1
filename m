From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Grayjay Desktop
Date: Mon, 03 Mar 2025 17:35:49 +0000
Message-ID: <366543.c2695103121@nixpkgs.nixlore.dev>
In-Reply-To: <366543@nixpkgs.nixlore.dev>
References: <366543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366543#issuecomment-2695103121
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any updates on this?

Grayjay desktop is still pretty buggy and breaks pretty frequently. It also has intermittent build issues due to problems with Git LFS. If it were in Nixpkgs it would end up broken for days at a time due to unstable's 3-4 release schedule. It also still relies on hacky patches to work. I probably won't be upstreaming the package until it is considered stable.

If you'd like to use it now, you can easily get it from my flake or copy the packages to your own config so you can keep them updated.
