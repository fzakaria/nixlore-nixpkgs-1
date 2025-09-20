From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Sat, 20 Sep 2025 02:06:28 +0000
Message-ID: <421125.c3314403893@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3314403893
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be very curious about thoughts from @pombredanne. Specifically about supporting both precise identifiers that are intrinsic to the Nix ecosystem (for auditing and tracking) as well as extrinsic identifiers (CPE, generic pURL type, etc) shared among others that would be relevant for third-party security tooling or integrations.
