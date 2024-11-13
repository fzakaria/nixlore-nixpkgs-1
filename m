From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix lima vz support by forcing Apple SDK 15 usage
Date: Wed, 13 Nov 2024 18:51:04 +0000
Message-ID: <354552.c2474467669@nixpkgs.nixlore.dev>
In-Reply-To: <354552@nixpkgs.nixlore.dev>
References: <354552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354552#issuecomment-2474467669
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI I bumped lima version and realized I need to also bump SDK to continue running ubuntu images with default templates, so something like this PR is also included in https://github.com/NixOS/nixpkgs/pull/355729
