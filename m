From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] semaphoreui: init at v2.19.17
Date: Sun, 06 Jul 2025 19:55:17 +0000
Message-ID: <422896.r2991587048@nixpkgs.nixlore.dev>
In-Reply-To: <422896@nixpkgs.nixlore.dev>
References: <422896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422896#pullrequestreview-2991587048
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there, hello. Welcome to Nixpkgs. A couple of nitpicks + some general tips:
- squash your commits, there should only remain (in your case) three: maintainer > package > module

Also, the program is under a free license, why not build from source?
