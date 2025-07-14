From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blender: 4.4 -> 4.5
Date: Mon, 14 Jul 2025 00:53:34 +0000
Message-ID: <415996.c3067460173@nixpkgs.nixlore.dev>
In-Reply-To: <415996@nixpkgs.nixlore.dev>
References: <415996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415996#issuecomment-3067460173
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Prince213 According to a Blender maintainer not directly familiar with TBB, they use the [VFX Reference Platform 2025](https://vfxplatform.com/) which recommends `2021.x`, I'm unsure what the difference between 2021.13 and 2022.x is, or why other packages are having issues with these versions, but it has me wary about shipping Blender against either version. Other distros seem to be skipping 2021.13 as well.

I have no experience with TBB, but my gut feeling is telling me that using 2021.12 is the best option, despite upstreams requirement for .13, we can revert the [PR](https://projects.blender.org/blender/blender/pulls/137063) if we start seeing users complain about stability.

Also WRT to the build failure for nix, I don't see any issues on TBB upstream related to it, have you considered reporting it as a bug?
