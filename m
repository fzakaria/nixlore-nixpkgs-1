From: "weitzj" <weitzj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerpipe: 1.0.0 -> 1.0.1
Date: Wed, 18 Dec 2024 16:37:14 +0000
Message-ID: <363673.c2551789736@nixpkgs.nixlore.dev>
In-Reply-To: <363673@nixpkgs.nixlore.dev>
References: <363673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363673#issuecomment-2551789736
X-GitHub-Login: weitzj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let‘s See how this works out. I think they introduced Major changes to the Building process and introduced more sources. 
probably here the Build works but files might be missing .

I probably would have to introduce nodejs building besides the Go building or maybe just skip this and copy the generated binaries from GitHub. This is probably against the nix philosophy.
