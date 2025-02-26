From: "austinwbest" <austinwbest@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] radarr: build from source
Date: Wed, 26 Feb 2025 00:42:31 +0000
Message-ID: <384974.c2683608996@nixpkgs.nixlore.dev>
In-Reply-To: <384974@nixpkgs.nixlore.dev>
References: <384974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384974#issuecomment-2683608996
X-GitHub-Login: austinwbest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is going to lead to nixos users (using these builds) losing support on the starr discord servers. Building from source is not supported (never has been) and is a use at your own risk / its your problem path. 

Once support/helpers figure out the user is on nixos they are likely to stop helping them and tell them to get support from the people who decided to build it from source, hardcode version numbers, remove built in packages which also break the apps because they have custom code to make things function properly (same concept as what plex does with its build of it)

Only reason i am even mentioning this is because it'll be a reference in the future when users ask why they cant get help...
