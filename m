From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: auto-update
Date: Thu, 15 May 2025 00:00:04 +0000
Message-ID: <407195.c2881855284@nixpkgs.nixlore.dev>
In-Reply-To: <407195@nixpkgs.nixlore.dev>
References: <407195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407195#issuecomment-2881855284
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder how this interacts with https://github.com/NixOS/nixpkgs/pull/405612.

Should not be a git merge conflicts but there still might be conflict changes. We should check, and if so, target staging-next.

cc @honnip
