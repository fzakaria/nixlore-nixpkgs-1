From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.rocprofiler: fix rocprof and rocprofv2
Date: Thu, 26 Oct 2023 15:14:05 +0000
Message-ID: <262798.c1781329380@nixpkgs.nixlore.dev>
In-Reply-To: <262798@nixpkgs.nixlore.dev>
References: <262798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262798#issuecomment-1781329380
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only things that don't work for me is ``rocprof`` with ``--hsa-trace``, and the default ``--stats``.
I can't get ``rocprofv2`` to fail at all.
(RX 6900 XT, gfx1030)
