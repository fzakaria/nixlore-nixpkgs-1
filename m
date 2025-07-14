From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] voicevox: 0.24.1 -> 0.24.2; voicevox-engine: 0.24.0 -> 0.24.1; voicevox-core: 0.15.8 -> 0.15.9
Date: Mon, 14 Jul 2025 11:57:23 +0000
Message-ID: <423965.c3069212983@nixpkgs.nixlore.dev>
In-Reply-To: <423965@nixpkgs.nixlore.dev>
References: <423965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423965#issuecomment-3069212983
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't have a darwin machine to test, but this is apparently failing to build. I'll try again with the sandbox disabled.

**Edit:** still fails with the sandbox off, specifically at the [npm-deps](https://github.com/eljamm/nixpkgs-review-gha/actions/runs/16266172584/job/45922233951#step:6:1908) step.

> (the ones I've seen are talk-only models)

Ah, that's why I couldn't find the Voidoll model in the piano roll. Thought it was paid-only.
