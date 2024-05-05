From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.gflanguages: 0.5.17 -> 0.6.0
Date: Sun, 05 May 2024 04:54:14 +0000
Message-ID: <309175.r2039581709@nixpkgs.nixlore.dev>
In-Reply-To: <309175@nixpkgs.nixlore.dev>
References: <309175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309175#pullrequestreview-2039581709
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks like this will require a corresponding update to glyphsets (and that itself requires an update to glyphslib)... but glyphsets and fontbakery are broken on master right now anyway. Fixed by https://github.com/NixOS/nixpkgs/pull/307382 which hasn't made it from staging to master yet.

So no harm in taking this update.

Reviewed-by: danc86 <danc86@users.noreply.github.com>
