From: "l1npengfih" <l1npengfih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vst2-sdk: init at 2018-06-11
Date: Fri, 24 Jan 2025 16:35:21 +0000
Message-ID: <376433.c2612940748@nixpkgs.nixlore.dev>
In-Reply-To: <376433@nixpkgs.nixlore.dev>
References: <376433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376433#issuecomment-2612940748
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might also want to fix the `with lib;` in oxefmsynth since we are editing the derivation anyway.

This should also close #371766 automatically. 

Hirenashah also seems to be inactive, but thats okay since the main oxefmsynth hasn't had a release for... a couple years now. :p
