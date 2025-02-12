From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] selinux: package bumps
Date: Wed, 12 Feb 2025 08:30:56 +0000
Message-ID: <381014.c2652983753@nixpkgs.nixlore.dev>
In-Reply-To: <381014@nixpkgs.nixlore.dev>
References: <381014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381014#issuecomment-2652983753
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please squash that last commit into the libselinux update? It's best not to leave intermediate states with broken builds where possible, as it makes bisection more difficult.
