From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixes for FFmpeg 7, round 1
Date: Mon, 09 Sep 2024 12:39:11 +0000
Message-ID: <340640.c2338015076@nixpkgs.nixlore.dev>
In-Reply-To: <340640@nixpkgs.nixlore.dev>
References: <340640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340640#issuecomment-2338015076
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for doing this! I think I'd prefer just a pin for liquidsoap for now. We'll bump when the new version get released properly. liquidsoap is developed like a lot of other software and only really maintains one release at a time, so the "being retired soon" is mostly a reflection of that. In any case we likely wont have to wait too long to unpin.

I'll experiment with the new version to see if anything will break horribly in the future as well. I just don't think nixpkgs-unstable should force all their users to do that experiment. Again thanks!
