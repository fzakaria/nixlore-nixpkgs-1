From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vintagestory: modernize
Date: Mon, 12 Jan 2026 06:36:47 +0000
Message-ID: <420002.r3649329001@nixpkgs.nixlore.dev>
In-Reply-To: <420002@nixpkgs.nixlore.dev>
References: <420002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420002#pullrequestreview-3649329001
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `$(IFS=:; echo)` trick doesn't work. Use the `concatStringsSep` provided by `$stdenv/setup` instead.
