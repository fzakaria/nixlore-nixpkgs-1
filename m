From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beets: modernize and disable failing test
Date: Fri, 28 Feb 2025 09:32:05 +0000
Message-ID: <385592.c2690163722@nixpkgs.nixlore.dev>
In-Reply-To: <385592@nixpkgs.nixlore.dev>
References: <385592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385592#issuecomment-2690163722
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, how do you produce these 1 comment Nixpkgs review reports? Do you aggregate the `report.md` files contents from different machines every time?

I have upstreamed this in [nixpkgs-review](https://github.com/Mic92/nixpkgs-review) for a long time now.
I simply run `nixpkgs-review pr --post-result --systems all 123456`.
