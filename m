From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: Support systemd initrd
Date: Fri, 01 Aug 2025 14:39:49 +0000
Message-ID: <291750.r3079502604@nixpkgs.nixlore.dev>
In-Reply-To: <291750@nixpkgs.nixlore.dev>
References: <291750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291750#pullrequestreview-3079502604
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Code LGTM; haven’t tested this myself but I expect you have done more thorough testing than I would. (This PR doesn’t flip the default, anyway.)

I personally don’t think it makes sense to support both systemd stage 1 and scripted stage 1 in something we ship as a self‐contained appliance, but since we’re adding support before changing the default that’s somewhat unavoidable for now anyway.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
