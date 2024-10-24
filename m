From: "jukremer" <jukremer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.librespot
Date: Thu, 24 Oct 2024 07:10:50 +0000
Message-ID: <350243.c2434475164@nixpkgs.nixlore.dev>
In-Reply-To: <350243@nixpkgs.nixlore.dev>
References: <350243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350243#issuecomment-2434475164
X-GitHub-Login: jukremer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we apply the [same fix as Arch](https://github.com/zotify-dev/zotify/issues/147#issuecomment-2212393115) did? 

> As the error message states, the easiest workaround for running zotify would be setting the environment variable (i.e. PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION=python zotify ...).
