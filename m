From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: Allow xwininfo to fail intermittently
Date: Wed, 28 Jan 2026 08:25:56 +0000
Message-ID: <402032.c3809745306@nixpkgs.nixlore.dev>
In-Reply-To: <402032@nixpkgs.nixlore.dev>
References: <402032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402032#issuecomment-3809745306
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm encountering this issue in https://github.com/NixOS/nixpkgs/pull/480400. The test keeps on trying to find the window indefinitely, even after applying this fix.
