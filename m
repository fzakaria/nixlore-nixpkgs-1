From: "traversaro" <traversaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: MuJoCo Python bindings
Date: Sun, 29 Oct 2023 20:57:03 +0000
Message-ID: <262698.c1784222924@nixpkgs.nixlore.dev>
In-Reply-To: <262698@nixpkgs.nixlore.dev>
References: <262698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262698#issuecomment-1784222924
X-GitHub-Login: traversaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @traversaro, I am working on an initial packaging with your system-wide dependency patches for MuJoCo. Thanks for those. I've reached as far as SdfLib currently and saw you did some CMake work there too. Is [your `conda` branch](https://github.com/traversaro/SdfLib/tree/conda) up-to-date, and are there any gotchas I should consider before looking into it?

Yes, it is kind of ready. That branch is meant to be used as done in https://github.com/traversaro/mujoco-conda-forge-ci/blob/usesystemdepsoptions2023sep/.github/workflows/ci.yml#L80, and with the further changes in mujoco in https://github.com/traversaro/mujoco/tree/usesystemdepsoptions2023sep .
