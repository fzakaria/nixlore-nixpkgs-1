From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: build from source
Date: Fri, 17 Jan 2025 19:47:22 +0000
Message-ID: <369346.c2599081403@nixpkgs.nixlore.dev>
In-Reply-To: <369346@nixpkgs.nixlore.dev>
References: <369346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369346#issuecomment-2599081403
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IANAL. I have read through the Anytype licence again, and I agree with you. Redistribution such as this is allowed. And therefore we should be OK with using unfreeRedistributable. Anytype gave explicit permission to redistribute Anytype as Flatpak (https://github.com/anyproto/anytype-ts/issues/74#issuecomment-2354593310), even marked our community-maintained Flatpak distribution as official. Therefore, there should be no issues caching the Anytype build in Hydra.

Btw., I have still not managed to get the update to 0.44.0 merged. So I would suggest continuing with this PR and if the previous PR remains unmerged, we will just have to squish building from source as well as the package update in a single PR and close the other one.
