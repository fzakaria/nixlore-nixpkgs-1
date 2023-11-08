From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/sudo: bring in line with release notes
Date: Wed, 08 Nov 2023 20:46:42 +0000
Message-ID: <262790.c1802650255@nixpkgs.nixlore.dev>
In-Reply-To: <262790@nixpkgs.nixlore.dev>
References: <262790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262790#issuecomment-1802650255
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@delroth Done.

I also wrote a NixOS test for SSH agent auth, which confirms this didn't break anything... but I need to debug why the VM doesn't exit when the test is done, so started [a separate PR](https://github.com/NixOS/nixpkgs/pull/266332) for that.
