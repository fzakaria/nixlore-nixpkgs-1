From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.torch: allow lazy loading libnvrtc
Date: Tue, 26 Mar 2024 15:25:29 +0000
Message-ID: <297590.r1960761935@nixpkgs.nixlore.dev>
In-Reply-To: <297590@nixpkgs.nixlore.dev>
References: <297590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297590#pullrequestreview-1960761935
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

If I understood correctly, instead of patching elf files for each path, we accumulate all the paths in an array and patch everything at once in the end, letting us change the order.

I really like this approach. We can only specify "insert before" currently, which isn't a complete way to control the path ordering, but I guess it's amply sufficient in practice.

Reviewed-by: yannham <yannham@users.noreply.github.com>
