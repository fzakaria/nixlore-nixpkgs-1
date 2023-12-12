From: "ahirner" <ahirner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: add SystemConfiguration for darwin, fixes ld
Date: Tue, 12 Dec 2023 15:01:33 +0000
Message-ID: <273647.c1852209543@nixpkgs.nixlore.dev>
In-Reply-To: <273647@nixpkgs.nixlore.dev>
References: <273647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273647#issuecomment-1852209543
X-GitHub-Login: ahirner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 8.has: clean-up means something doesn't evaluate

Thanks, I interpreted that more optimistically  ;) 

> Did you forget to add inherit (darwin.apple_sdk.frameworks) SystemConfiguration 

I forgot to push. Fixed.
