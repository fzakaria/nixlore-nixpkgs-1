From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python312Packages.inkex: fix build
Date: Sun, 15 Dec 2024 08:58:55 +0000
Message-ID: <365140.c2543580018@nixpkgs.nixlore.dev>
In-Reply-To: <365140@nixpkgs.nixlore.dev>
References: <365140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365140#issuecomment-2543580018
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the problem, I needed to add `stripLen = 1` as well
