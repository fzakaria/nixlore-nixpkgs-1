From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.org-xlatex: apply patch removing the usage of polyfill.io
Date: Tue, 09 Jul 2024 00:38:21 +0000
Message-ID: <325592.c2215797124@nixpkgs.nixlore.dev>
In-Reply-To: <325592@nixpkgs.nixlore.dev>
References: <325592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325592#issuecomment-2215797124
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Emacs packages are auto-packaged. Applying patches like this will break on the next package update.
It's better to fix the issue by updating the package instead. See https://github.com/NixOS/nixpkgs/pull/325686.
