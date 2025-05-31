From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] readest: 0.9.43 -> 0.9.51; disable telemetry
Date: Sat, 31 May 2025 17:55:58 +0000
Message-ID: <411465.c2925513712@nixpkgs.nixlore.dev>
In-Reply-To: <411465@nixpkgs.nixlore.dev>
References: <411465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411465#issuecomment-2925513712
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shall I remove the added opt-out, or should we keep it just to be sure?

Let's keep it, just for the sake of having it opt-out by default. Plus, if my observation doesn't hold true in the future and telemetry starts working again, then we'd need to re-add it, anyways.
