From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glog: disable broken test
Date: Wed, 15 Jan 2025 15:49:39 +0000
Message-ID: <371915.c2593292351@nixpkgs.nixlore.dev>
In-Reply-To: <371915@nixpkgs.nixlore.dev>
References: <371915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371915#issuecomment-2593292351
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah. `folly` and friends were broken too. You can look at https://github.com/NixOS/nixpkgs/pull/371610 for how to patch downstream CMake files to hold `glog `correctly.
