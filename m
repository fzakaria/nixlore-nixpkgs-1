From: "jmarmstrong1207" <jmarmstrong1207@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Vesktop
Date: Mon, 11 Mar 2024 12:33:35 +0000
Message-ID: <293083.c1988337758@nixpkgs.nixlore.dev>
In-Reply-To: <293083@nixpkgs.nixlore.dev>
References: <293083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293083#issuecomment-1988337758
X-GitHub-Login: jmarmstrong1207
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hate to resurrect something closed - but did anyone determine a fix for this?
> 
> How do we get around it?

Don't worry, this issue is still open. You were looking at the duplicate issue referenced above. 

But to fix this, you can install vesktop from the unstable channel. [Here is how for non-flakes](https://discourse.nixos.org/t/installing-only-a-single-package-from-unstable/5598). If you are using nix flakes, [use this](https://discourse.nixos.org/t/use-unstable-version-for-some-packages/32880)
