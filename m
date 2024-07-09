From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `hostnamectl hostname --static` should be allowed
Date: Tue, 09 Jul 2024 05:00:53 +0000
Message-ID: <285464.c2216526319@nixpkgs.nixlore.dev>
In-Reply-To: <285464@nixpkgs.nixlore.dev>
References: <285464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285464#issuecomment-2216526319
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also see: https://github.com/NixOS/nixpkgs/issues/224080#issuecomment-1509170912

It might make sense to conditionally allow setting the static hostname interactively when `networking.hostName` is not set.
