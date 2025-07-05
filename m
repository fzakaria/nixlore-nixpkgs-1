From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-pgrx: 0.12.6 -> 0.15.0
Date: Sat, 05 Jul 2025 09:10:40 +0000
Message-ID: <407527.c3038574758@nixpkgs.nixlore.dev>
In-Reply-To: <407527@nixpkgs.nixlore.dev>
References: <407527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407527#issuecomment-3038574758
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> every postgresql extension that uses cargo-pgrx essentially needs to pin its version anyway

Is that so?

In that case we maybe should package every version? Use a `generic.nix` file to package it generically and then provide attributes for all versions?

Or is that too much of an effort?
