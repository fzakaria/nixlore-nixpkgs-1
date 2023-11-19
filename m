From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: fix build with clang 16
Date: Sun, 19 Nov 2023 22:17:38 +0000
Message-ID: <268191.c1817995262@nixpkgs.nixlore.dev>
In-Reply-To: <268191@nixpkgs.nixlore.dev>
References: <268191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268191#issuecomment-1817995262
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay I think I get it. It should be fixed once nixpkgs-unstable gets this patch and the problem probably appeared when I updated macOS today. Sorry for the confusion! I'll try again in a few days

If you switch to nixpkgs-unstable, Helix should build, but that may cause issues with NixOS since something is presumably preventing the nixos-unstable channel from advancing.
