From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-webui: 0.3.10 -> 0.3.11
Date: Fri, 02 Aug 2024 10:37:30 +0000
Message-ID: <331504.c2265083596@nixpkgs.nixlore.dev>
In-Reply-To: <331504@nixpkgs.nixlore.dev>
References: <331504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331504#issuecomment-2265083596
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I made this yesterday: https://github.com/NixOS/nixpkgs/pull/331590 but @mweinelt told me it was not a good idea.
I tried to bisect the issue in `opentelemetry-instrumentation-asgi` but I ended up modifying all the `opentelemetry` packages, and it was really a pain to understand what was going on... I gave up.
