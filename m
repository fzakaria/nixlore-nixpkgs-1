From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.tensorflow: use tensorflow-bin by default
Date: Wed, 09 Oct 2024 20:34:12 +0000
Message-ID: <345658.c2403380426@nixpkgs.nixlore.dev>
In-Reply-To: <345658@nixpkgs.nixlore.dev>
References: <345658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345658#issuecomment-2403380426
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we satisfy TensorFlow dependencies with our binary package – if it is our blessed TensorFlow – then it seems like it would be confusing and bad for `python3Packages.tensorflow` to not be the binary package we actually use.
