From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs_22
Date: Wed, 19 Feb 2025 11:33:16 +0000
Message-ID: <383044.c2668373366@nixpkgs.nixlore.dev>
In-Reply-To: <383044@nixpkgs.nixlore.dev>
References: <383044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383044#issuecomment-2668373366
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hard to tell if it's flaky or another software or even hardware difference between your local machine and hydra (FWIW I also am not able to reproduce that failure). I've opened https://github.com/nodejs/node/pull/57135 to get more useful error output.
