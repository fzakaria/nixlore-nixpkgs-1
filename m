From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.11] postgresql: 13.20 -> 13.21, 14.17 -> 14.18, 15.12 -> 15.13, 16.8 -> 16.9, 17.4 -> 17.5
Date: Wed, 07 May 2025 18:42:59 +0000
Message-ID: <405012.c2859861756@nixpkgs.nixlore.dev>
In-Reply-To: <405012@nixpkgs.nixlore.dev>
References: <405012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405012#issuecomment-2859861756
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We will have to see how many rebuilds we have here. We will most likely do the 17.4 -> 17.5 part via staging-24.11.

Edit: Correction, the 16.8 -> 16.9 part will go through staging-24.11, because v16 is still the default on stable.
