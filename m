From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.stdenv: drop curl from the bootstrap
Date: Mon, 18 Mar 2024 17:03:09 +0000
Message-ID: <296750.c2004466539@nixpkgs.nixlore.dev>
In-Reply-To: <296750@nixpkgs.nixlore.dev>
References: <296750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296750#issuecomment-2004466539
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So i think you could move forward with this change by removing the overlay
> 
> https://github.com/NixOS/nixpkgs/blob/3551c607f454ee855e54db5686464c8dcf83ceae/pkgs/stdenv/darwin/make-bootstrap-tools.nix#L3-L18
> 
> which is causing the eval failure and then you won't be depending on my change.

Would changing the overlay affect your PR? If you’re getting close, this one can wait for it.
