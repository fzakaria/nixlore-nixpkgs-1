From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-runtime: init at 3.7.0
Date: Wed, 21 Aug 2024 13:29:30 +0000
Message-ID: <334274.c2302064937@nixpkgs.nixlore.dev>
In-Reply-To: <334274@nixpkgs.nixlore.dev>
References: <334274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334274#issuecomment-2302064937
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit message is not right. It should be a single commit message per package.
As `kata-images` is an inner component of `kata-runtime`, you could add `kata-images` package to kata-runtime.passthru and avoid the reference at top-level.
Then, you could make it a single commit, but the package would be `kata-runtime: init at 3.7.0`.
