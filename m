From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.sphinxcontrib-trio: init at 1.1.2
Date: Sat, 30 Mar 2024 22:31:22 +0000
Message-ID: <296880.r1970065127@nixpkgs.nixlore.dev>
In-Reply-To: <296880@nixpkgs.nixlore.dev>
References: <296880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296880#pullrequestreview-1970065127
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`10.rebuild-linux: 0` doesn't seem right, did you forget to add a `callPackage` somewhere?
