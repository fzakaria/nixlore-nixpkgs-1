From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: unbreak on darwin
Date: Tue, 05 Dec 2023 02:08:39 +0000
Message-ID: <272166.r1763784917@nixpkgs.nixlore.dev>
In-Reply-To: <272166@nixpkgs.nixlore.dev>
References: <272166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272166#pullrequestreview-1763784917
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

I’m less concerned about these patches breaking in the future because Mesa shouldn’t generally be used on Darwin anyway. If MoltenVK ever gets featureful enough to support Zink, things might be different, but that’s several years away at least.

Reviewed-by: reckenrode <reckenrode@users.noreply.github.com>
