From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] wivrn: init at 0.15
Date: Fri, 05 Apr 2024 11:40:45 +0000
Message-ID: <299830.c2039587666@nixpkgs.nixlore.dev>
In-Reply-To: <299830@nixpkgs.nixlore.dev>
References: <299830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299830#issuecomment-2039587666
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How would I use a package that isn't merged into nixpkgs yet but is in a different PR? I would like to install `monado-vulkan-layers` from [#301044 (comment)](https://github.com/NixOS/nixpkgs/pull/301044#issuecomment-2033106270) in the module

You could cherry-pick the commit and then drop it during a rebase once the other PR gets merged.
