From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ollama: 0.1.24 -> 0.1.26
Date: Sun, 25 Feb 2024 20:59:40 +0000
Message-ID: <290363.c1963059560@nixpkgs.nixlore.dev>
In-Reply-To: <290363@nixpkgs.nixlore.dev>
References: <290363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290363#issuecomment-1963059560
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mevatron Thank you for testing. This appears to be the same issue as abysssol/ollama-flake#4. I think that this is caused by the difference in version between the installed driver from nixos and the one exposed to ollama through unstable nixpkgs. This may be solvable by defaulting to the driver installed in `/run/opengl-driver/lib`, if it contains the nvidia driver. Please try again with the newest commit, and see if that works for you.
