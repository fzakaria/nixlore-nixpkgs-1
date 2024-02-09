From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/apparmor: fix error on nixos-rebuild if no profiles are present
Date: Fri, 09 Feb 2024 09:20:01 +0000
Message-ID: <283900.c1935580544@nixpkgs.nixlore.dev>
In-Reply-To: <283900@nixpkgs.nixlore.dev>
References: <283900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283900#issuecomment-1935580544
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We'll have to do the rebuild for https://github.com/NixOS/nixpkgs/pull/287441 anyways, so if we get https://github.com/NixOS/nixpkgs/pull/285915 into the same staging run, the rebuild amount is the same.
