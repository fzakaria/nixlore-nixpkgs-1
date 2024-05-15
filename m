From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.numpy_2: init at 2.0.0
Date: Wed, 15 May 2024 23:28:59 +0000
Message-ID: <310837.c2113647808@nixpkgs.nixlore.dev>
In-Reply-To: <310837@nixpkgs.nixlore.dev>
References: <310837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310837#issuecomment-2113647808
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For libraries, we can only offer exactly one version of a popular dependency, because otherwise we'd run into conflicts, if different versions were propagated into some package.

Check if you can get numexpr unpinned, else downgrade it.
