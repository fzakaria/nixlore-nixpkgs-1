From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Wed, 08 Oct 2025 01:37:59 +0000
Message-ID: <332296.c3379272898@nixpkgs.nixlore.dev>
In-Reply-To: <332296@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#issuecomment-3379272898
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since this issue: #445447 I think you need to add "-DCMAKE_POLICY_VERSION_MINIMUM=3.5" to the package (or maybe update it if it's already fixed upstream).

Thanks! Rebased with master and the added minimum version (upstream isn't fixed yet).
