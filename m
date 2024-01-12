From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamescope: 3.12.5 -> 3.13.19, refactor
Date: Fri, 12 Jan 2024 10:15:03 +0000
Message-ID: <280465.c1888813586@nixpkgs.nixlore.dev>
In-Reply-To: <280465@nixpkgs.nixlore.dev>
References: <280465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280465#issuecomment-1888813586
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would use the submodule, which will most likely fail because we don't have all the wlroots dependencies in the environment. I don't know if this is really a problem? We could go back to manually fetching all the submodules we know we want to vendor, I guess, but that also doesn't feel great.
