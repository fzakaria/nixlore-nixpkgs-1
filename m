From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bsddb3-6.2.9
Date: Wed, 26 Jun 2024 08:40:49 +0000
Message-ID: <322424.c2191142768@nixpkgs.nixlore.dev>
In-Reply-To: <322424@nixpkgs.nixlore.dev>
References: <322424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322424#issuecomment-2191142768
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thisnis fixed with #321940 being merged into master, however if you use the 24.05 branch, that hasn't been backported. You should upgrade your nixpkgs-unstable branch and rebuild to fix this.
