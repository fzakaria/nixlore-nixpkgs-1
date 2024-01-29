From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnuradio3_{9,8}: fix build
Date: Mon, 29 Jan 2024 20:40:00 +0000
Message-ID: <284481.c1915524276@nixpkgs.nixlore.dev>
In-Reply-To: <284481@nixpkgs.nixlore.dev>
References: <284481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284481#issuecomment-1915524276
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh actually this `pkgs/by-name` check failure should be fixed now that I merged https://github.com/NixOS/nixpkgs/pull/284765. So the next time you push to this PR, `pkgs/by-name` CI should turn green
