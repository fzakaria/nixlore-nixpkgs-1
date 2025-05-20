From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-files: fix tests involving io-uring
Date: Tue, 20 May 2025 06:59:50 +0000
Message-ID: <408602.r2852910764@nixpkgs.nixlore.dev>
In-Reply-To: <408602@nixpkgs.nixlore.dev>
References: <408602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408602#pullrequestreview-2852910764
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I am approving this, because it works.
Though I am not convinced that this cherry pick is a useful practice.
And it basically adds a `Cargo.lock` file back into the repo.

Reviewed-by: a-kenji <a-kenji@users.noreply.github.com>
