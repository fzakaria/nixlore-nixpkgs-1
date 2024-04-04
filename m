From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] Hardware enablement policies in nixpkgs
Date: Thu, 04 Apr 2024 16:56:08 +0000
Message-ID: <301541.c2037720415@nixpkgs.nixlore.dev>
In-Reply-To: <301541@nixpkgs.nixlore.dev>
References: <301541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301541#issuecomment-2037720415
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sounds good. Let's start with one platform, like the framework, and build an image of how full support would look. It could be banging that part of nixos-hardware into shape, with CI, and when it's ready, copy it into nixpkgs. Maybe add a wiki page for the hardware as well?

In terms of policy, because hardware profiles are hard to test, we might want to have a minimum of 2-3 contributors who own said platform and are interested in contributing. I think that's how OpenWRT decides which hardware to support.
