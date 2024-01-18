From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: generalize and refactor setup hooks
Date: Thu, 18 Jan 2024 09:33:52 +0000
Message-ID: <281576.c1898116290@nixpkgs.nixlore.dev>
In-Reply-To: <281576@nixpkgs.nixlore.dev>
References: <281576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281576#issuecomment-1898116290
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting seems to work, and it's a little less verbose, so I changed that. I'm happy to revert to using a proper lambda if needed.

Otherwise it's good to go on my hand, tested to build and run `cudaPackages_12.saxpy` on the Jetson.
