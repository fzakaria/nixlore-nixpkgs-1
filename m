From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdrop: 0.5.0 -> 0.6.0
Date: Mon, 02 Sep 2024 20:08:19 +0000
Message-ID: <338832.c2325261096@nixpkgs.nixlore.dev>
In-Reply-To: <338832@nixpkgs.nixlore.dev>
References: <338832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338832#issuecomment-2325261096
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's ofborg doing that. But yes I know, it does evaluation on that platform. Then it decides this platform is not supported and will not try to build it. But since Darwin is almost permanently backlogged it'll often seem the bottleneck. Don't sweat it 😁
