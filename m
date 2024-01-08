From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/c2fmzq-server: allow setting bool settings to false
Date: Mon, 08 Jan 2024 08:15:20 +0000
Message-ID: <279479.r1808273818@nixpkgs.nixlore.dev>
In-Reply-To: <279479@nixpkgs.nixlore.dev>
References: <279479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279479#pullrequestreview-1808273818
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we maybe use `apply` in the `settings` option to perform the bool to string conversion on that level?
