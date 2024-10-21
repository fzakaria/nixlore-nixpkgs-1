From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccid: properly build with new meson build files
Date: Mon, 21 Oct 2024 09:02:13 +0000
Message-ID: <350153.r2381387174@nixpkgs.nixlore.dev>
In-Reply-To: <350153@nixpkgs.nixlore.dev>
References: <350153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350153#pullrequestreview-2381387174
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should ideally have an `installCheckPhase` or a `passthru.tests.*` that would catch this problem if it happened again.
