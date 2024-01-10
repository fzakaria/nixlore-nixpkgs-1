From: "eyeinsky" <eyeinsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] keybase: 6.0.2 -> 6.2.4; keybase-gui: 6.0.2 -> 6.2.4; backport to 23.05
Date: Wed, 10 Jan 2024 12:57:58 +0000
Message-ID: <279435.c1884803769@nixpkgs.nixlore.dev>
In-Reply-To: <279435@nixpkgs.nixlore.dev>
References: <279435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279435#issuecomment-1884803769
X-GitHub-Login: eyeinsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teutat3s  What is the command that you use to get this error? When in the nixpkgs repo, the following command succeeds for me `nix-build . -A keybase` (and also for `keybase-gui`). Is there anything else I could try to reproduce, maybe clear the download cache somehow?
