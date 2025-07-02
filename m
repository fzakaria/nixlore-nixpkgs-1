From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zipline: 4.1.2 -> 4.2.0, set meta.platforms
Date: Wed, 02 Jul 2025 20:18:42 +0000
Message-ID: <421785.c3029210876@nixpkgs.nixlore.dev>
In-Reply-To: <421785@nixpkgs.nixlore.dev>
References: <421785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421785#issuecomment-3029210876
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please use the "Things done" checklist in the PR template to reflect which steps you took to verify the update.

See https://github.com/NixOS/nixpkgs/pull/421804#issuecomment-3029196896, marking as draft for now.

> Please also investigate the aarch64-linux ofborg failure.

Postgres fails to start in time, shouldn't be related to this PR. I will test this myself on another aarch64-linux system to make sure though.
