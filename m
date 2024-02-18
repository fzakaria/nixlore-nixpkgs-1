From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri: 0.1.1 -> 0.1.2
Date: Sun, 18 Feb 2024 19:07:58 +0000
Message-ID: <289578.c1951416865@nixpkgs.nixlore.dev>
In-Reply-To: <289578@nixpkgs.nixlore.dev>
References: <289578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289578#issuecomment-1951416865
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm curious, why is there a separate `Cargo.lock` for nixpkgs? Should it not be okay to include just `${src}/Cargo.lock`? Is the one checked into nixpkgs different in any meaningful way?
