From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_6_7: fix Rust support with current rustc
Date: Sat, 27 Jan 2024 18:03:47 +0000
Message-ID: <283893.c1913277812@nixpkgs.nixlore.dev>
In-Reply-To: <283893@nixpkgs.nixlore.dev>
References: <283893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283893#issuecomment-1913277812
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added the appropriate patch to linux_testing.  It won't build though, because it needs https://github.com/NixOS/nixpkgs/pull/284307, which has to go through staging.
