From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.lxml-html-clean: pin libxml2 to 2.13.8
Date: Thu, 26 Jun 2025 04:38:41 +0000
Message-ID: <419870.c3007024929@nixpkgs.nixlore.dev>
In-Reply-To: <419870@nixpkgs.nixlore.dev>
References: <419870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419870#issuecomment-3007024929
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was bisecting libxml2 (https://github.com/NixOS/nixpkgs/commit/5b2bb408a08e07180d872525414f38d7e2d69a92). they are trying to comply HTML5 Spec (probably was before but more than that)
