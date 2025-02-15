From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simple-scan: install missing icons
Date: Sat, 15 Feb 2025 15:37:38 +0000
Message-ID: <381004.c2660974722@nixpkgs.nixlore.dev>
In-Reply-To: <381004@nixpkgs.nixlore.dev>
References: <381004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381004#issuecomment-2660974722
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm, actually I can reproduce part of the issue now, it looks like I don't need a scanner to reproduce this, at least for "Reorder Pages" :upside_down_face: (for `scanner-symbolic` it is still likely a configuration issue though)

Last time I found [similar issue](https://github.com/elementary/quick-settings/pull/32) upstream suggests it is some racing condition but it is unclear to me how "racing" applies here right now.
