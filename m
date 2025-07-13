From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dupeguru
Date: Sun, 13 Jul 2025 20:01:39 +0000
Message-ID: <424849.c3067272627@nixpkgs.nixlore.dev>
In-Reply-To: <424849@nixpkgs.nixlore.dev>
References: <424849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424849#issuecomment-3067272627
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes indeed. I'm not 100% sure how Nixpkgs conventions like for this to be done, but in my personal projects I'd probably just `.override` setuptools to use an older version.
