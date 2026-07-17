From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libeufin: don't override patch phase
Date: Fri, 17 Jul 2026 14:48:34 +0000
Message-ID: <407028.c5004475416@nixpkgs.nixlore.dev>
In-Reply-To: <407028@nixpkgs.nixlore.dev>
References: <407028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407028#issuecomment-5004475416
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome, thanks for the info.

**PS:** There are currently ~216 [^1] instances of this pattern in `pkgs`, so perhaps it may be sprintable as well.

[^1]: `rg --files-with-matches "patchPhase = ''" pkgs | wc -l`
