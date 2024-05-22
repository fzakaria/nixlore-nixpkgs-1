From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] furmark: init at 2.3.0.0
Date: Wed, 22 May 2024 17:27:26 +0000
Message-ID: <290458.c2125381473@nixpkgs.nixlore.dev>
In-Reply-To: <290458@nixpkgs.nixlore.dev>
References: <290458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290458#issuecomment-2125381473
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, they're saying it's checking the `version` attribute for even unsupported platforms. I guess the other option would be something like `versions.${system} or throw "Unsupported platform"` but I'm not sure how to run the release checks hence went with the simple revert PR.
