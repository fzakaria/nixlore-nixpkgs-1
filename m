From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_20: 1.20.10 -> 1.20.11
Date: Wed, 08 Nov 2023 04:06:23 +0000
Message-ID: <266182.c1800992128@nixpkgs.nixlore.dev>
In-Reply-To: <266182@nixpkgs.nixlore.dev>
References: <266182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266182#issuecomment-1800992128
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry @zowoq .. seems there was a data-race.
Closing this PR in favor of:
- https://github.com/NixOS/nixpkgs/pull/266181
