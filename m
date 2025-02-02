From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] restinio: fix build
Date: Sun, 02 Feb 2025 15:24:31 +0000
Message-ID: <375955.c2629439618@nixpkgs.nixlore.dev>
In-Reply-To: <375955@nixpkgs.nixlore.dev>
References: <375955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375955#issuecomment-2629439618
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On second thought, this isn't a catch2 problem at all, but rather a restinio tests bug. Since `test.metaprogramming` defines a custom `main` there's no way it can output the necessary info for the automatic test discovery. Previously it just happened to work because empty output was treated as an empty list of tests.

I feel like catch2 not allowing this any more is still a regression. That said, restinio should probably reorganize their test directory structure to make it clear that not all tests are implemented with the catch2 framework.
