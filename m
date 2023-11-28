From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Function for transforming store path contents
Date: Tue, 28 Nov 2023 14:36:50 +0000
Message-ID: <264541.c1829971979@nixpkgs.nixlore.dev>
In-Reply-To: <264541@nixpkgs.nixlore.dev>
References: <264541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264541#issuecomment-1829971979
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally we'd be able to produce the same store path through this. This would then allow cache sharing when https://github.com/NixOS/nix/issues/9259 is implemented.
