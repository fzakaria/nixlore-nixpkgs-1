From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] freeimage: unstable-2021-11-01 -> 3.18.0-unstable-2024-04-18
Date: Mon, 17 Mar 2025 18:21:36 +0000
Message-ID: <369766.c2730463408@nixpkgs.nixlore.dev>
In-Reply-To: <369766@nixpkgs.nixlore.dev>
References: <369766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369766#issuecomment-2730463408
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, `cuda-samples` failing to build isn't a very big deal. That package is currently quite broken anyway and we're probably going to stop building the samples in `cuda-samples` that depend on freeimage by default anyway.

Can't comment about the other failing packages though.
