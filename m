From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lvm2: 2.03.23 -> 2.03.25
Date: Thu, 17 Oct 2024 08:57:23 +0000
Message-ID: <312314.c2418959058@nixpkgs.nixlore.dev>
In-Reply-To: <312314@nixpkgs.nixlore.dev>
References: <312314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312314#issuecomment-2418959058
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears this broke boot for at least one user: https://github.com/NixOS/nixpkgs/issues/346935

I think we should revert until that situation is cleared up.
