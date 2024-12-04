From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitbutler: 0.12.16 -> 0.14.4
Date: Wed, 04 Dec 2024 02:14:11 +0000
Message-ID: <355366.c2516015256@nixpkgs.nixlore.dev>
In-Reply-To: <355366@nixpkgs.nixlore.dev>
References: <355366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355366#issuecomment-2516015256
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The app now launches and doesn't try to update, but instead shows an error about the list of endpoints being empty. Properly patching this out will probably take me a bit, as they have actually rolled their own updater based on Tauri's APIs

Let me know if there is interest in merging this in its current form, though. Might be worth unbreaking the package and bringing it to a supported version with a warning rather than waiting
