From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: assert `open` option is manually set on drivers >= 560
Date: Thu, 05 Sep 2024 18:10:48 +0000
Message-ID: <339025.c2332355353@nixpkgs.nixlore.dev>
In-Reply-To: <339025@nixpkgs.nixlore.dev>
References: <339025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339025#issuecomment-2332355353
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've not been following too closely the history of this module but it seems this change now sets a default value to the `open` option. I think previously you had to pick a version, but with this change it will just default to `open` which may break systems with older GPUs.
