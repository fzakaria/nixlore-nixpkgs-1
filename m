From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uxplay: 1.68.3 -> 1.69
Date: Thu, 15 Aug 2024 03:33:34 +0000
Message-ID: <334330.c2290493341@nixpkgs.nixlore.dev>
In-Reply-To: <334330@nixpkgs.nixlore.dev>
References: <334330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334330#issuecomment-2290493341
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the aarch64-darwin error is not caused by the version bump, version 1.68.3 also failed on current nixpkgs git HEAD with the same error https://hydra.nixos.org/job/nixpkgs/trunk/uxplay.aarch64-darwin

I'll just merge this PR as is.

@NixOS/nixpkgs-merge-bot merge
