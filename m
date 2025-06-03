From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpx-animator: init at 1.8.2
Date: Tue, 03 Jun 2025 17:14:38 +0000
Message-ID: <409600.c2936373759@nixpkgs.nixlore.dev>
In-Reply-To: <409600@nixpkgs.nixlore.dev>
References: <409600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409600#issuecomment-2936373759
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I know it will let someone override it with overrideAttrs 

That and package code should be kept as simple as possible and so some measure of duplicated logic is fine. It also makes future diffs easier.
