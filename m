From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: mark version < 30 as insecure and tell users to use emacs30
Date: Sun, 02 Mar 2025 05:56:03 +0000
Message-ID: <386174.c2692574091@nixpkgs.nixlore.dev>
In-Reply-To: <386174@nixpkgs.nixlore.dev>
References: <386174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386174#issuecomment-2692574091
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this broke every single package that depends on the `emacs` alias, like `xdp-tools`, and probably more.
