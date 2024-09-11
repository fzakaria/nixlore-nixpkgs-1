From: "49RpK5dY" <49RpK5dY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Electron apps don't launch: Cannot find target for triple amdgcn
Date: Wed, 11 Sep 2024 17:43:00 +0000
Message-ID: <340196.c2344306567@nixpkgs.nixlore.dev>
In-Reply-To: <340196@nixpkgs.nixlore.dev>
References: <340196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340196#issuecomment-2344306567
X-GitHub-Login: 49RpK5dY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem with mpv.
```
ac: Unknown GPU, using 0 for raster_config
Cannot find target for triple amdgcn-- Unable to find target for this triple (no targets are registered)
zsh: segmentation fault (core dumped)
```
The system is 24.05 stable `44a71ff39c182edaf25a7ace5c9454e7cba2c658` but mpv is from unstable. AMD GPU RX 5700. When locking unstable packages at `71e91c409d1e654808b2621f28a327acfdad8dc2` works but any update to unstable brakes mpv.
