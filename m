From: "SebastianWendel" <SebastianWendel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prometheus-dnssec-exporter: init
Date: Fri, 12 Apr 2024 10:40:42 +0000
Message-ID: <302375.c2051511993@nixpkgs.nixlore.dev>
In-Reply-To: <302375@nixpkgs.nixlore.dev>
References: <302375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302375#issuecomment-2051511993
X-GitHub-Login: SebastianWendel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I hope everything should now be implemented correctly. Thanks for the support!

I still have a question about the version attribute, @eclairevoyant had suggested this to me as a change in https://github.com/NixOS/nixpkgs/pull/299230. The date and unstable are understandable, but what can I interpret the zero as? I looked in the manual but didn't find anything suitable or searched incorrectly. Do you have a source where I can read more about versioning? Or is this simply the version tag of the nix package definition?
