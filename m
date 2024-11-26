From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.spacy-models: fix model builds
Date: Tue, 26 Nov 2024 07:26:45 +0000
Message-ID: <356705.c2499864518@nixpkgs.nixlore.dev>
In-Reply-To: <356705@nixpkgs.nixlore.dev>
References: <356705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356705#issuecomment-2499864518
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review! I have made all the requested changes, except for trimming the `dependencies`. This is an error on our side (upstream), they are hard dependencies, I'll make sure to get them added to `setup.cfg` for the next release.
