From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.deviceTree: update doc
Date: Mon, 18 Nov 2024 23:29:41 +0000
Message-ID: <293983.c2484382135@nixpkgs.nixlore.dev>
In-Reply-To: <293983@nixpkgs.nixlore.dev>
References: <293983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293983#issuecomment-2484382135
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that change doesn't make sense. The current example uses the new syntax, while this PR reverts back to the old and IMO inferior syntax that I got rid of in https://github.com/NixOS/nixpkgs/commit/8e4b3323d1a6ae7911ae29bd319cd75f1d41b8aa.
