From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloudPackages: Include all apps
Date: Fri, 05 Sep 2025 09:46:19 +0000
Message-ID: <418955.c3257745229@nixpkgs.nixlore.dev>
In-Reply-To: <418955@nixpkgs.nixlore.dev>
References: <418955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418955#issuecomment-3257745229
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> clear expectation management

How would you like to do this? Just add something in the docs?

> what was our conclusion for apps requiring special packaging (e.g. recognize)?

I'm not sure either, but in the current form the custom derivations still work and replace the "generated" ones.
Maybe we also need some list of apps that should be excluded, so we can remove them from the list in case an app is reported as broken. Then it would not be available, until someone contributes a custom derivation to make it work properly.
This should then also be added to the "expectation management" part, so people know how to report/fix.
