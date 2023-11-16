From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shared-mime-info: 2.3 -> 2.4
Date: Thu, 16 Nov 2023 16:41:10 +0000
Message-ID: <267850.c1814822579@nixpkgs.nixlore.dev>
In-Reply-To: <267850@nixpkgs.nixlore.dev>
References: <267850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267850#issuecomment-1814822579
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could avoid the mass rebuilds if Glib didn't use this package in its tests (as I recall).
