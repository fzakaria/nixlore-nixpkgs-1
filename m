From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-bad: disable DirectFB
Date: Tue, 11 Mar 2025 21:54:08 +0000
Message-ID: <387419.r2676199166@nixpkgs.nixlore.dev>
In-Reply-To: <387419@nixpkgs.nixlore.dev>
References: <387419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387419#pullrequestreview-2676199166
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Darwin rebuilds seem to be purely because compile flags are in a different order, this *should* not break anything. Diff lgtm at a glance, but CI will tell.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
