From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] presage: drop
Date: Mon, 23 Jun 2025 11:07:13 +0000
Message-ID: <418258.c2995988213@nixpkgs.nixlore.dev>
In-Reply-To: <418258@nixpkgs.nixlore.dev>
References: <418258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418258#issuecomment-2995988213
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI I'll need to re-introduce `presage`, since `lomiri-keyboard` seems to depend on it (https://github.com/NixOS/nixpkgs/pull/415445).

Sailfish OS maintains a fork of this at https://github.com/sailfish-keyboard/presage, with the last commit in 2024-07-01. The Debian package seems to be using some patches from there. I'm planning to use that fork directly, if that sounds fine to everyone.
