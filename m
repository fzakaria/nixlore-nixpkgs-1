From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: document commonly used fetchgit flags
Date: Mon, 18 Nov 2024 07:31:01 +0000
Message-ID: <355685.c2482153023@nixpkgs.nixlore.dev>
In-Reply-To: <355685@nixpkgs.nixlore.dev>
References: <355685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355685#issuecomment-2482153023
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking about this again, I don't think it was necessary to backport this for https://github.com/NixOS/nixpkgs/pull/355973 because this is just docs whereas the actual important thing for backports is the functionality.

It doesn't hurt to have this aswell as the docs in 24.11 but I won't backport to 24.05.
