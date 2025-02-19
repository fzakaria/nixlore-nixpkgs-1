From: "katyo" <katyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rapidocr-onnxruntime: rm broken tests with cudaSupport
Date: Wed, 19 Feb 2025 10:42:10 +0000
Message-ID: <382920.c2668251707@nixpkgs.nixlore.dev>
In-Reply-To: <382920@nixpkgs.nixlore.dev>
References: <382920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382920#issuecomment-2668251707
X-GitHub-Login: katyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also disabled test_long_img because it requires fetch image from github.
