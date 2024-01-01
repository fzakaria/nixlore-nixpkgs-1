From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapack-reference: 3.11 -> 3.12.0
Date: Mon, 01 Jan 2024 14:32:00 +0000
Message-ID: <276548.c1873351184@nixpkgs.nixlore.dev>
In-Reply-To: <276548@nixpkgs.nixlore.dev>
References: <276548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276548#issuecomment-1873351184
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The header files from `lapack-reference`  are exposed in via the wrapper, hence the large number of rebuilds. The new functions introduced in lapack-reference-3.12.0 are already present in the latest OpenBlas. I thus expect no problems.
I picked a few packages depending `lapack`, which did not reveal any problems.
