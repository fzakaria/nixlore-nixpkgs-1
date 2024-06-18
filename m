From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: split out the Darwin build into a separate expression
Date: Tue, 18 Jun 2024 20:03:14 +0000
Message-ID: <319047.r2126383822@nixpkgs.nixlore.dev>
In-Reply-To: <319047@nixpkgs.nixlore.dev>
References: <319047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319047#pullrequestreview-2126383822
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I hacked up glxgears to build on macOS and got a blazing 12445.432 FPS on XQuartz with this PR applied. LGTM

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
