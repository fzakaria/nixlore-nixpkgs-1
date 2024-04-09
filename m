From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.scPipe: fix build
Date: Tue, 09 Apr 2024 19:30:55 +0000
Message-ID: <302211.r1990004490@nixpkgs.nixlore.dev>
In-Reply-To: <302211@nixpkgs.nixlore.dev>
References: <302211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302211#pullrequestreview-1990004490
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Building and loading is successful, even though it complains about `samtools` not being available. But I guess it's the user who should install and then supply the path to `samtools`. LGTM

Reviewed-by: b-rodrigues <b-rodrigues@users.noreply.github.com>
