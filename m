From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dangerzone: init at 0.9.1
Date: Thu, 28 Aug 2025 09:03:56 +0000
Message-ID: <405920.c3232612712@nixpkgs.nixlore.dev>
In-Reply-To: <405920@nixpkgs.nixlore.dev>
References: <405920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405920#issuecomment-3232612712
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having rebased and tried building again, I can't reproduce your problem, @AkechiShiro, sorry. (Podman reports it's using that same container image for me.)

Have updated `sourceProvenance`, though my hope was that it would propagate from the images themselves (which were marked as `sourceTypes.binaryNativeCode` already).

I don't think there's much I can do packaging-wise in the case that Podman isn't enabled.
