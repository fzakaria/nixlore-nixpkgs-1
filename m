From: "tcb678" <tcb678@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313Packages.accelerate: failure on darwin
Date: Sat, 28 Jun 2025 17:52:29 +0000
Message-ID: <420372.c3015929477@nixpkgs.nixlore.dev>
In-Reply-To: <420372@nixpkgs.nixlore.dev>
References: <420372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420372#issuecomment-3015929477
X-GitHub-Login: tcb678
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for report. The issue should be fixed with [#420124](https://github.com/NixOS/nixpkgs/pull/420124).

@Moraxyc 

Looks like the integration tests in #420124 failed with similar errors for aarch64 and x86_64 darwin so perhaps not, but will continue to monitor.
