From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: opencv with cuda support
Date: Wed, 04 Sep 2024 21:41:01 +0000
Message-ID: <338315.c2330194521@nixpkgs.nixlore.dev>
In-Reply-To: <338315@nixpkgs.nixlore.dev>
References: <338315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338315#issuecomment-2330194521
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#339619 would close this; I'm working on it at the moment.

OpenCV 4.10 supports CUDA 12.4+, but we only have 4.9 packaged right now. Not sure how invasive the changes are to support CUDA 12.4+, but if it's a must-have you can try finding the patches and applying them with `overrideAttrs`.
