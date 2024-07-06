From: "chairbender" <chairbender@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swap-keys: init at 1.0.0
Date: Sat, 06 Jul 2024 02:33:42 +0000
Message-ID: <323070.c2211595721@nixpkgs.nixlore.dev>
In-Reply-To: <323070@nixpkgs.nixlore.dev>
References: <323070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323070#issuecomment-2211595721
X-GitHub-Login: chairbender
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol thanks for taking the time to review, and going above and beyond in letting me know about the finalAttrs pattern!

I believe I've applied the requested changes. 

I originally had the package version as "1.0.0" because the tag in the source repo was "v1.0", and I was not sure if there was a naming convention in this repo on package versions, but I got the impression that "x.y.z" was preferred. Since you suggested finalAttrs, I think you were suggesting I use that to set both the package version and the git "rev" field? Meaning, it's fine if the package version now doesn't follow the "x.y.z" pattern? In any case, that's what I've done.
