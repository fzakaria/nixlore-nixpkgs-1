From: "flurie" <flurie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bazel 7.1 -> 7.3
Date: Wed, 04 Sep 2024 16:58:48 +0000
Message-ID: <338264.c2329566746@nixpkgs.nixlore.dev>
In-Reply-To: <338264@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264#issuecomment-2329566746
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think these changes are pretty well localized to the Bazel derivation itself, so I do think this is fine to upgrade in place.

I've switched to Bazel 7.3.1 and did not find any issues after updating the hashes.

I'm going to mark this as ready for review while recognizing that the tests have not been updated yet.
