From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta: Fall back to fullName for the license name
Date: Sun, 13 Jul 2025 12:51:39 +0000
Message-ID: <424808.c3067030735@nixpkgs.nixlore.dev>
In-Reply-To: <424808@nixpkgs.nixlore.dev>
References: <424808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424808#issuecomment-3067030735
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that’s fair. Maybe it makes sense to prefer `fullName` or `spdxId` in these user‐facing messages. I think the idea is that you can pinpoint which entry of `meta.licenses` is causing it, but probably users don’t care too much about that.
