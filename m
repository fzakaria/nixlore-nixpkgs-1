From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: include fonts from system
Date: Wed, 10 Apr 2024 05:34:45 +0000
Message-ID: <302862.c2046570745@nixpkgs.nixlore.dev>
In-Reply-To: <302862@nixpkgs.nixlore.dev>
References: <302862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302862#issuecomment-2046570745
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> my point is that, comparing to the current situation on master, even a random font is better, because there is a non-zero chance that it happens to be readable. But it's zero chance to be readable if everything is tofu.

My point is that, if a user encounters tofu, they can override with the `extraPkgs` arg, choose some font they are happy with, and move on. If we forcibly put all the fonts on the system in, how will they fix that situation? They would have to override `extraPkgs` without including the old values, or filter out the fonts manually - I would consider that an even worse experience.
