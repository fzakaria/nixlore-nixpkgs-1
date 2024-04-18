From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nh: coerce flake option to string
Date: Thu, 18 Apr 2024 08:36:02 +0000
Message-ID: <305004.c2063330123@nixpkgs.nixlore.dev>
In-Reply-To: <305004@nixpkgs.nixlore.dev>
References: <305004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305004#issuecomment-2063330123
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I remember it raised an error about invalid type, but I probably did something wrong. It works now.

Can I update this PR to add `apply = toString;`?
