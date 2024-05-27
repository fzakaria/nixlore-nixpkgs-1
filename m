From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] v8: 9.7.106.18 -> 12.5.227.9
Date: Mon, 27 May 2024 00:14:57 +0000
Message-ID: <314404.c2132448079@nixpkgs.nixlore.dev>
In-Reply-To: <314404@nixpkgs.nixlore.dev>
References: <314404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314404#issuecomment-2132448079
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It depends on whether v8 is just using aligned allocations or whether it’s actually invoking `aligned_alloc`. The error suggests the latter, but I don’t get any hits on `aligned_alloc` when searching the v8 mirror on GitHub.
