From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bespokesynth: Modernise, 1.2.1 -> 1.3.0
Date: Mon, 30 Dec 2024 12:58:36 +0000
Message-ID: <367767.c2565452456@nixpkgs.nixlore.dev>
In-Reply-To: <367767@nixpkgs.nixlore.dev>
References: <367767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367767#issuecomment-2565452456
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it should be submitted nonetheless, so we can point at it as a "we tried" and `fetchpatch` the change into the vendored JUCE. We should only vendor this if upstream shuts down the PR as unacceptable for non-technical reasons, or if the upstream-submitted commit cannot be applied to the vendored JUCE without changes.
