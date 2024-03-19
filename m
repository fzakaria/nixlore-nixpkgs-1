From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] jetbrains.*: add installCheckPhase tests for remote-dev servers
Date: Tue, 19 Mar 2024 18:35:41 +0000
Message-ID: <297216.c2007875372@nixpkgs.nixlore.dev>
In-Reply-To: <297216@nixpkgs.nixlore.dev>
References: <297216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297216#issuecomment-2007875372
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should these be package tests instead? The manual [says](https://nixos.org/manual/nixpkgs/stable/#ssec-installCheck-phase):

> It is often better to add tests that are not part of the source distribution to `passthru.tests` …

Which seems to be the case here.
