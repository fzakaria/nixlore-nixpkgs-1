From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akkoma-admin-fe: Fix build for x86_64-darwin
Date: Mon, 19 May 2025 21:32:50 +0000
Message-ID: <408346.r2852041855@nixpkgs.nixlore.dev>
In-Reply-To: <408346@nixpkgs.nixlore.dev>
References: <408346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408346#pullrequestreview-2852041855
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have unfortunately no way to test this due to lack of hardware access.

Would it perhaps make sense to specify `meta.platforms` so that it is built by Hydra?
