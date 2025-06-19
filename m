From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] awf: 1.4.0 -> 3.0.0
Date: Thu, 19 Jun 2025 15:58:34 +0000
Message-ID: <417475.c2988578926@nixpkgs.nixlore.dev>
In-Reply-To: <417475@nixpkgs.nixlore.dev>
References: <417475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417475#issuecomment-2988578926
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thing is missing: awf-extended can't be installed when awf is installed (files conflicts)

This can be installed at the same time if the user uses `lib.hiPrio`, though it would just overwrite the awf files. And yeah, the other option is to just rename everything. But I do not think installing both at the same time is really something to worry about.
