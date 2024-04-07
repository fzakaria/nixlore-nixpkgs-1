From: "mxmlnkn" <mxmlnkn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.rapidgzip: 0.13.0 -> 0.13.1
Date: Sun, 07 Apr 2024 10:01:32 +0000
Message-ID: <300996.r1984960576@nixpkgs.nixlore.dev>
In-Reply-To: <300996@nixpkgs.nixlore.dev>
References: <300996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300996#pullrequestreview-1984960576
X-GitHub-Login: mxmlnkn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Contains a major bugfix resulting in 8 KiB chunk sizes, which cripples performance and sometimes also results in decompression failures because of a debug check.

Reviewed-by: mxmlnkn <mxmlnkn@users.noreply.github.com>
