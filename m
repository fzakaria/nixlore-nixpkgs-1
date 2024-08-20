From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima-bin: Fix completion generation
Date: Tue, 20 Aug 2024 09:28:42 +0000
Message-ID: <331782.c2298402216@nixpkgs.nixlore.dev>
In-Reply-To: <331782@nixpkgs.nixlore.dev>
References: <331782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331782#issuecomment-2298402216
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@YorikSar ~~Seems like we can just move the shellCompletion installation to the `postDist` phase. Then we don´t have to patch manually.~~

EDIT: See https://github.com/NixOS/nixpkgs/pull/331782#discussion_r1722997774
