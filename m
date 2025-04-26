From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL2_mixer: fix configure warnings
Date: Sat, 26 Apr 2025 17:16:34 +0000
Message-ID: <402066.c2832448565@nixpkgs.nixlore.dev>
In-Reply-To: <402066@nixpkgs.nixlore.dev>
References: <402066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402066#issuecomment-2832448565
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the logs, libxmp is missing from some dependents now - should it go into propagation or be explicitly listed?
