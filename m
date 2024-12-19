From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] indi-3rdparty: fix udev rules
Date: Thu, 19 Dec 2024 15:39:25 +0000
Message-ID: <366371.c2554684302@nixpkgs.nixlore.dev>
In-Reply-To: <366371@nixpkgs.nixlore.dev>
References: <366371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366371#issuecomment-2554684302
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if there's some sort of linter that one could write (maybe as a `installCheckPhase` hook) that would scan for these paths and blow up if found. It's way too easy to miss that an upstream commit added something like this, and then have silent it-doesn't-work-on-Nix problems.
