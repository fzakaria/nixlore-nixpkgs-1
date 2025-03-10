From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jujutsu: Fix test failure in sandbox
Date: Mon, 10 Mar 2025 03:36:24 +0000
Message-ID: <388595.c2709347790@nixpkgs.nixlore.dev>
In-Reply-To: <388595@nixpkgs.nixlore.dev>
References: <388595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388595#issuecomment-2709347790
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you give more detail (e.g. a log)? The package builds successfully on Hydra, which uses the sandbox on Linux. It would be weird for just this one specific test to have issues.
