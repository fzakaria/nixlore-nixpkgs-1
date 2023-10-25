From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minimise/remove `environment.defaultPackages`
Date: Wed, 25 Oct 2023 11:51:08 +0000
Message-ID: <263289.c1779095900@nixpkgs.nixlore.dev>
In-Reply-To: <263289@nixpkgs.nixlore.dev>
References: <263289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263289#issuecomment-1779095900
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the original idea behind `defaultPackages` was to gradually move stuff from `requiredPackages` to there. See https://github.com/NixOS/nixpkgs/issues/32405#issuecomment-678659550.
