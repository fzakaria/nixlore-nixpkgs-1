From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] umap: init at 3.4.0
Date: Thu, 13 Nov 2025 14:36:12 +0000
Message-ID: <413335.c3528120052@nixpkgs.nixlore.dev>
In-Reply-To: <413335@nixpkgs.nixlore.dev>
References: <413335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413335#issuecomment-3528120052
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Added a "start script", so we can remove the `passthru`. I updated the Devenv configuration above.

Adding the start script is fine, but I think that the `passthu` of the Python path should be kept for those that want to do something custom with the package.
