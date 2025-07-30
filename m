From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] genei-fonts: init
Date: Wed, 30 Jul 2025 05:50:41 +0000
Message-ID: <424306.r3069969169@nixpkgs.nixlore.dev>
In-Reply-To: <424306@nixpkgs.nixlore.dev>
References: <424306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424306#pullrequestreview-3069969169
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you could use `srcs` in place of `src` and use a single derivation so you don't need `symlinkJoin`.

Your commit msg and PR title are incorrect, please update.
