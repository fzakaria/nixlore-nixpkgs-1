From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc14: fix internal compiler error on aarch64
Date: Tue, 15 Apr 2025 12:50:24 +0000
Message-ID: <398407.c2804946724@nixpkgs.nixlore.dev>
In-Reply-To: <398407@nixpkgs.nixlore.dev>
References: <398407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398407#issuecomment-2804946724
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps we should bump the snapshot again, if these fixes are already upstream?

They are upstream, but only in trunk (gcc 15) - they have not been backported to gcc 14 branch yet as can be seen in the upstream bugzilla.
