From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Tue, 21 Nov 2023 22:38:05 +0000
Message-ID: <268378.r1743238408@nixpkgs.nixlore.dev>
In-Reply-To: <268378@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#pullrequestreview-1743238408
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi, I'm the person behind most of the ROCm stuff on nixpkgs nowadays.
Can't believe we're already at this point, great work!
There's a few problems though, mostly outlined in the comments below.
The ROCm version is likely not working because it needs ``torchvision`` and ``torchaudio`` to be the ROCm variants. https://github.com/comfyanonymous/ComfyUI#amd-gpus-linux-only
From what I can tell, there's no ``setup.py`` or ``pyproject.toml`` in the project, which is irritating because then we could add this to ``python-packages`` instead. ~~I'm unsure if there's a better alternative than what you're currently doing in this PR.~~ See: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1401272735 and https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1401275299
I may be missing some things, but overall aside from the things I've commented on, it looks good!
