From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_22: 22.6.0 -> 22.7.0
Date: Tue, 03 Sep 2024 02:50:44 +0000
Message-ID: <336556.c2325514159@nixpkgs.nixlore.dev>
In-Reply-To: <336556@nixpkgs.nixlore.dev>
References: <336556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336556#issuecomment-2325514159
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version suffers from https://github.com/nodejs/node/issues/54543. There is a merged PR (https://github.com/nodejs/node/pull/54565) waiting for a v22.8.0 release. We may want to roll back here, vendor the PR, or just let it be broken until the next release since this isn’t the default version anyway.
