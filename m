From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cozette: add .psf
Date: Thu, 22 May 2025 05:19:09 +0000
Message-ID: <301440.c2899936983@nixpkgs.nixlore.dev>
In-Reply-To: <301440@nixpkgs.nixlore.dev>
References: <301440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301440#issuecomment-2899936983
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about simply including the pre-built PSF files, like in first [commit](https://github.com/NixOS/nixpkgs/pull/301440/commits/1fddd029c8b8c5ffc3bc656db1b1ce6164b8a7a6), and refining it later in a follow-up PR such as #371226 if needed? :pray: 

Personally, I override the current package by including the pre-built PSF files, and there have already been three duplicated PRs:

- https://github.com/NixOS/nixpkgs/pull/359122
- https://github.com/NixOS/nixpkgs/pull/406514
- https://github.com/NixOS/nixpkgs/pull/409549
