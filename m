From: "MatthewCash" <MatthewCash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.volar: add meta.mainProgram
Date: Wed, 24 Jan 2024 23:06:32 +0000
Message-ID: <283569.c1909067909@nixpkgs.nixlore.dev>
In-Reply-To: <283569@nixpkgs.nixlore.dev>
References: <283569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283569#issuecomment-1909067909
X-GitHub-Login: MatthewCash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have no idea what volar is. Your PR looks fine, I just wondered if the following is expected ?

Volar is a language server for Vue. This error is expected, clients must first pick a parameter (like `--stdio`) that selects a channel of communication.
