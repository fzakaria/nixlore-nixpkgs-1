From: "anna328p" <anna328p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo,rustc: 1.74.0 -> 1.74.1
Date: Sat, 16 Dec 2023 01:07:40 +0000
Message-ID: <272969.c1858654472@nixpkgs.nixlore.dev>
In-Reply-To: <272969@nixpkgs.nixlore.dev>
References: <272969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272969#issuecomment-1858654472
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rust-lang/rust/issues/117976

This update fixes a breaking bug in rustc that causes internal compiler errors on previously valid, stable code. I am currently unable to build some of my projects with 1.74.0.
