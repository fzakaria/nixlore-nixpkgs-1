From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bear: reformat, fix build failure
Date: Mon, 14 Oct 2024 14:39:05 +0000
Message-ID: <348399.c2411458543@nixpkgs.nixlore.dev>
In-Reply-To: <348399@nixpkgs.nixlore.dev>
References: <348399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348399#issuecomment-2411458543
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't take a look immediately, but either way I reckon getting it to work with v28 upstream will be fairly easy. I wouldn't be surprised if it didn't yet only because protobuf tends to be pretty out-of-date on Linux in my experience, I don't think protobuf C++ really has any guaranteed-to-be-stable APIs across versions so it's always painful to deal with. Hopefully some day there will be a better way to catch these sorts of trivial build failures easier...
