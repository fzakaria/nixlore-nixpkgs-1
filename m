From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: refactor json.load() logic for better error message
Date: Wed, 02 Jul 2025 22:48:54 +0000
Message-ID: <421916.r2980847162@nixpkgs.nixlore.dev>
In-Reply-To: <421916@nixpkgs.nixlore.dev>
References: <421916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421916#pullrequestreview-2980847162
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We probably still need to throw the exception, not just print it. I don't know python well enough; what's the appropriate way to add context to an exception but still throw it? @JulienMalka?
