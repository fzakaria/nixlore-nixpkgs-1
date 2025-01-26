From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-aoc: use versionCheckHook
Date: Sun, 26 Jan 2025 20:57:43 +0000
Message-ID: <377069.c2614588309@nixpkgs.nixlore.dev>
In-Reply-To: <377069@nixpkgs.nixlore.dev>
References: <377069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377069#issuecomment-2614588309
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, I didn't check staging before, sorry. Regarding the second change, this is just to have the usual version check in the install check phase instead of having a separate test derivation.
