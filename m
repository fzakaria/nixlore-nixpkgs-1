From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opentelemetry-collector-releases: init at 0.114.0
Date: Thu, 21 Nov 2024 14:09:52 +0000
Message-ID: <357386.c2491308265@nixpkgs.nixlore.dev>
In-Reply-To: <357386@nixpkgs.nixlore.dev>
References: <357386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357386#issuecomment-2491308265
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I moved the builder next to the rest and will stop there for now. It's already better than what we had before.

nixpkgs-vet is unhappy that the builder is moving out of pkgs/by-name, but pkgs/by-name doesn't handle package sets.

A follow-up work would be to build the updater script. I'll be motivated to work on that once the updates become annoying.
