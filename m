From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Sat, 27 Jul 2024 13:14:40 +0000
Message-ID: <318226.c2254146942@nixpkgs.nixlore.dev>
In-Reply-To: <318226@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#issuecomment-2254146942
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> due to other commitments i no longer have time to work on this. will leave the PRs open but someone else will need to move them forward.

haven't quit quite yet. pushed the meson patch. builds successfully on 54 packages that use meson + cmake in nativeBuildInputs.

at 674 successful builds, 0 failures, from random sample of 3534 packages that use cmake but not strictDeps. strictDeps (908 packages) were already tested.
