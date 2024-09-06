From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ranger: make ueberzug default for image preview
Date: Fri, 06 Sep 2024 04:08:45 +0000
Message-ID: <324319.r2284639657@nixpkgs.nixlore.dev>
In-Reply-To: <324319@nixpkgs.nixlore.dev>
References: <324319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324319#pullrequestreview-2284639657
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that I review the changes, I don't think we should fully remove `w3m`.

The change is good in updating the `rc.conf` file to set a different default viewer, but `w3m` should still be available if someone still has it in their own local `rc.conf`.

So this change should not remove `w3m` from `propagagedBuildInputs` nor remove the fix to `img_display`.
