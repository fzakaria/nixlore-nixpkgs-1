From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/python3Packages: pytest segfaults across multiple packages on Apple silicon
Date: Thu, 10 Jul 2025 17:04:15 +0000
Message-ID: <423831.c3058256833@nixpkgs.nixlore.dev>
In-Reply-To: <423831@nixpkgs.nixlore.dev>
References: <423831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423831#issuecomment-3058256833
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > [@doronbehar](https://github.com/doronbehar) -- for scipy
> 
> 1. Why am I pinged for this?
> 2. Also, have you tried discussing this with `gpytorch` maintainers?
> 3. Are you claiming there's a general issue with pytest and scipy/scikit-learn modules? Have you tried to run these tests outside a Nix build environment? Or even with Nix sandbox disabled?

I'm seeing the same error happen in other `scikit-learn`-using packages. I brought you in because 1) you'd likely have something to contribute, and 2) so you could keep an eye out if you see this happening elsewhere in the scipy ecosystem.
