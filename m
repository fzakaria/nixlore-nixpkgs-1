From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebengine: fix missing GN dependency
Date: Tue, 04 Mar 2025 18:59:38 +0000
Message-ID: <386846.c2698614181@nixpkgs.nixlore.dev>
In-Reply-To: <386846@nixpkgs.nixlore.dev>
References: <386846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386846#issuecomment-2698614181
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah in that case we should probably just vendor the patch. I just don't want to end up in a situation where we hit Gentoo bugzilla with traffic for no real reason.
