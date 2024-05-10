From: "reedriley" <reedriley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: patch to fix unlocking encrypted fs at boot with bcachefs-tools-1.7.0
Date: Fri, 10 May 2024 13:55:34 +0000
Message-ID: <310504.c2104655911@nixpkgs.nixlore.dev>
In-Reply-To: <310504@nixpkgs.nixlore.dev>
References: <310504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310504#issuecomment-2104655911
X-GitHub-Login: reedriley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> PR title should be "Patch to fix boot with _encrypted_ root".

Nit?  It's not restricted to the root fs - seems to be any unlocked at boot.
