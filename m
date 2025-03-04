From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] granted: remove withFish flag completely
Date: Tue, 04 Mar 2025 14:55:09 +0000
Message-ID: <387013.r2657893290@nixpkgs.nixlore.dev>
In-Reply-To: <387013@nixpkgs.nixlore.dev>
References: <387013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387013#pullrequestreview-2657893290
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for contributing to nixpkgs. I have updated your PR title in accordance with our [commit guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions), I urge you to do the same for the commit message.

As for the PR, it's not about just one file, it's about adding another chain of dependency (see line 81). I am not sure if users who don't actually use fish, would want to have fish in their system closure.

https://github.com/NixOS/nixpkgs/blob/b10b79c793674e2b37d92d77addea937bbab0375/pkgs/by-name/gr/granted/package.nix#L81

Nonetheless, whether this should be enabled all the time, would be the decision of package maintainer or user demand. My personal opinion would be to still keep the flag, even if we decide to enable it by default.
