From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swift: force-unwrap file handles in `swift-tools-support-core`
Date: Sat, 13 Jan 2024 18:24:54 +0000
Message-ID: <269015.r1820080720@nixpkgs.nixlore.dev>
In-Reply-To: <269015@nixpkgs.nixlore.dev>
References: <269015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269015#pullrequestreview-1820080720
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think this is fine for now. We should probably find a better structure for patches in shared swiftpm deps within the toolchain, but I'd rather have things working soon.

`patchFlags` may be able to replace the `swiftpmMakeMutable` hack, I'm not sure. It may not have been around when the swiftpm code was written. But I think that's something we should look at separately as well.

Reviewed-by: stephank <stephank@users.noreply.github.com>
