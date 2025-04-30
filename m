From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.ipywebrtc: init at 0.6.0
Date: Wed, 30 Apr 2025 09:19:13 +0000
Message-ID: <402858.c2841340867@nixpkgs.nixlore.dev>
In-Reply-To: <402858@nixpkgs.nixlore.dev>
References: <402858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402858#issuecomment-2841340867
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not entirely sure about this one yet. While I've been able to successfully play the big buck bunny video example with it, I've seen some javascript errors suggesting a version incompatibility - the one a source build currently fails with - see https://github.com/NixOS/nixpkgs/pull/402858/files#diff-514d35a40bb9a49adfd365e0078fc2e3569d3351792e046686f2f653a79f0165R17

There's a [Jupyter Lab v4 draft PR](https://github.com/maartenbreddels/ipywebrtc/pull/135) upstream, it might make sense to wait until upstream is migrated before adding this, or much more testing is needed.
