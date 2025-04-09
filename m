From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maturin: Sorts RECORD file in wheel archives to make them deterministic
Date: Wed, 09 Apr 2025 12:27:30 +0000
Message-ID: <397290.c2789536675@nixpkgs.nixlore.dev>
In-Reply-To: <397290@nixpkgs.nixlore.dev>
References: <397290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397290#issuecomment-2789536675
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The wheel builder in this case would be https://github.com/PyO3/maturin.

Really? But then that patch shouldn't have had any effect, right? As that seems to patch https://github.com/pypa/wheel/blob/main/src/wheel/wheelfile.py#L232 ?
