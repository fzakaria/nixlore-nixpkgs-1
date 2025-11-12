From: "LorenzBischof" <LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] umap: init at 3.4.0
Date: Wed, 12 Nov 2025 20:41:36 +0000
Message-ID: <413335.c3523839702@nixpkgs.nixlore.dev>
In-Reply-To: <413335@nixpkgs.nixlore.dev>
References: <413335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413335#issuecomment-3523839702
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to 3.4.0 and reverted `collectstatic` to run at startup again to align with [upstream behavior](https://github.com/umap-project/umap/blob/master/docker/entrypoint.sh#L7)
