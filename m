From: "jeffmccune" <jeffmccune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm: 3.17.3 -> 3.18.2
Date: Wed, 21 May 2025 17:22:13 +0000
Message-ID: <408841.c2898703816@nixpkgs.nixlore.dev>
In-Reply-To: <408841@nixpkgs.nixlore.dev>
References: <408841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408841#issuecomment-2898703816
X-GitHub-Login: jeffmccune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maintainer of Holos here.  I agree with @marcusramberg on this point:

> I think this version is a bit broken, I suggest holding up for 3.18.1 - at least it caused weird rendering problems with prometheus-stack here.

FYI, I haven't done any testing of Helm 3.18 yet in holos upstream of nix, so I leave it up to you folks how to handle the integration at the nix distribution level.  We doc the versions we test with upstream here: https://holos.run/docs/setup/#dependencies

@cameronraysmith Thank you for the heads up at https://github.com/holos-run/holos/issues/433
