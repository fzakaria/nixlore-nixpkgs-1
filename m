From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rdkafka: switch to cmake, split outputs, remove static library from non-static targets, fix static build
Date: Wed, 23 Oct 2024 01:04:44 +0000
Message-ID: <349725.c2430590240@nixpkgs.nixlore.dev>
In-Reply-To: <349725@nixpkgs.nixlore.dev>
References: <349725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349725#issuecomment-2430590240
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And did you check whether which is really still needed?

Ty, good point, neither are python (only used in tests now, which we don't run since they require a kafka cluster), and pkg-config (cmake does its thing).

> Don't you want to rebase now that the finalAttrs PR is merged?

Not really necessary, but I guess I might as well.
