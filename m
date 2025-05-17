From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mono: 6.12.0.182 -> 6.14.1
Date: Sat, 17 May 2025 14:49:50 +0000
Message-ID: <401409.c2888437848@nixpkgs.nixlore.dev>
In-Reply-To: <401409@nixpkgs.nixlore.dev>
References: <401409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401409#issuecomment-2888437848
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pointer cast thing is now included in the release. I kicked a compile on aarch64-linux. And updating this to 6.14.1 is fair. Whether you want to squash `6.12.0.182 -> 6.14.1` is up to you, but figured it'd be easier to review if i just added the subsequent update in a second commit.
