From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: 8.3 -> 8.4
Date: Sat, 29 Mar 2025 17:17:10 +0000
Message-ID: <394112.c2763806563@nixpkgs.nixlore.dev>
In-Reply-To: <394112@nixpkgs.nixlore.dev>
References: <394112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394112#issuecomment-2763806563
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tt-rss doesn't provide a required version anywhere and their recommended installation method is to use docker.

If I'm right their current version uses php 8.4 https://gitlab.tt-rss.org/tt-rss/tt-rss/-/blob/master/.docker/app/Dockerfile#L12
