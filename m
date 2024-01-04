From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencomposite: unstable-2023-09-11 -> unstable-2023-12-28
Date: Thu, 04 Jan 2024 07:30:11 +0000
Message-ID: <274529.c1876601482@nixpkgs.nixlore.dev>
In-Reply-To: <274529@nixpkgs.nixlore.dev>
References: <274529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274529#issuecomment-1876601482
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll hopefully be able to try this out later today. Were you able to start a Steam game using this?

Yep! H3VR worked perfectly fine

> I personally don't think we need a separate repo for this. While development does happen quickly, it doesn't appear to be particularly unstable from the packaging side as evidenced by the fact that you were able to do an update after >3 months by simply bumping the src. 

While that is true, my main issue is that both OpenComposite and Monado don't provide regular releases. It's mostly a shot in the dark when bumping as we have to hope that nothing is broken. Having a separate overlay, similar to [nix-community/nixpkgs-wayland](https://github.com/nix-community/nixpkgs-wayland), allows people to always track the latest revisions for their XR stack without having to override packages themselves or wait for PRs to merge in Nixpkgs.

Considering that the number of open Nixpkgs PRs is slowly growing, I am not so sure about regularly updating unstable packages.
My main driver for doing so was so that I could use those newer versions conveniently on my own system.
