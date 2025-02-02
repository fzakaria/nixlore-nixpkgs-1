From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] restinio: fix build
Date: Sun, 02 Feb 2025 06:31:58 +0000
Message-ID: <375955.c2629265537@nixpkgs.nixlore.dev>
In-Reply-To: <375955@nixpkgs.nixlore.dev>
References: <375955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375955#issuecomment-2629265537
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On second thought, this isn't a catch2 problem at all, but rather a restinio tests bug. Since `test.metaprogramming` defines a custom `main` there's no way it can output the necessary info for the automatic test discovery. Previously it just happened to work because empty output was treated as an empty list of tests.
