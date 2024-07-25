From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] livebook: fix service not starting when LIVEBOOK_COOKIE was not set
Date: Thu, 25 Jul 2024 15:35:36 +0000
Message-ID: <329905.c2250708131@nixpkgs.nixlore.dev>
In-Reply-To: <329905@nixpkgs.nixlore.dev>
References: <329905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329905#issuecomment-2250708131
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works! Thanks a lot.

Before we merge, may I suggest that you add a separate commit  to put either you, me or both of us as maintainers of the module? It should be [quite simple](https://nixos.org/manual/nixos/unstable/#sec-meta-attributes).
