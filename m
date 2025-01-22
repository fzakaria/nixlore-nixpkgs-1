From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Binaries built from nixpkgs can't access local network outside of GUI or SSH sessions on macOS 15
Date: Wed, 22 Jan 2025 11:14:09 +0000
Message-ID: <375072.c2606959316@nixpkgs.nixlore.dev>
In-Reply-To: <375072@nixpkgs.nixlore.dev>
References: <375072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375072#issuecomment-2606959316
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is the same issue as what I found with the Nix-installed [Localsend](https://localsend.org/) app. It can't discover other devices on the network when running on Sequoia, meanwhile the manually installed app works.
