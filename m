From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cxxopts: set C++ std to 17 to fix building with icu4c-76.1
Date: Tue, 25 Feb 2025 09:36:46 +0000
Message-ID: <384606.c2681323252@nixpkgs.nixlore.dev>
In-Reply-To: <384606@nixpkgs.nixlore.dev>
References: <384606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384606#issuecomment-2681323252
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pinning has many drawbacks and should be avoided if possible. With change proposed here the build is still failing in the tests, but @definfo already opened a PR upstream for us to fix that: https://github.com/jarro2783/cxxopts/pull/450/files.

I believe we should integrate that as soon as it is merged and unpin icu here.
