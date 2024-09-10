From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gfortran48, gcc48, texinfo5: removal of the old version
Date: Tue, 10 Sep 2024 22:06:26 +0000
Message-ID: <341100.r2293871393@nixpkgs.nixlore.dev>
In-Reply-To: <341100@nixpkgs.nixlore.dev>
References: <341100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341100#pullrequestreview-2293871393
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks; I approve.

I am working on removing all GCC versions older than GCC 10, because they’re unsupported upstream and require additional complexity to work with modern Darwin SDKs. (GCC 10 is unsupported upstream too, but relied on by e.g. some old CUDA versions.) But that requires a bit more work to remove users in‐tree, so there’s no reason to hold this up.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
