From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bubblewrap:
Date: Thu, 17 Apr 2025 02:48:04 +0000
Message-ID: <399300.c2811591525@nixpkgs.nixlore.dev>
In-Reply-To: <399300@nixpkgs.nixlore.dev>
References: <399300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399300#issuecomment-2811591525
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This appears to be an AppArmor issue. I'm not sure how that could be managed better by the package.

I don't know AppArmor but it sounds like you need to remove some AppArmor restrictions on bubblewrap: https://discourse.ubuntu.com/t/understanding-apparmor-user-namespace-restriction/58007#p-148026-define-bwrap-profile
