From: "nicball" <nicball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Mon, 25 Nov 2024 09:06:52 +0000
Message-ID: <347222.c2497341634@nixpkgs.nixlore.dev>
In-Reply-To: <347222@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2497341634
X-GitHub-Login: nicball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix also recognizes them as runtime dependencies. This is not the case for firefox.

You can query it by nix-store -qR or  nix path-info -sShr.
