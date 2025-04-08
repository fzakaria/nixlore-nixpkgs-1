From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: Add libGL as a LD library for JetBrains IDEs
Date: Tue, 08 Apr 2025 12:00:07 +0000
Message-ID: <397059.r2749719292@nixpkgs.nixlore.dev>
In-Reply-To: <397059@nixpkgs.nixlore.dev>
References: <397059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397059#pullrequestreview-2749719292
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, but shouldn't all of the other `jetbrainsProduct`'s also include that change since that agent could also be used in Jetbrains IDE's other than IDEA?

Reviewed-by: dtomvan <dtomvan@users.noreply.github.com>
