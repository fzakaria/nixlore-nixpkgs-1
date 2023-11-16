From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: hoppscotch (self-hosted, not desktop electron app)
Date: Thu, 16 Nov 2023 11:09:49 +0000
Message-ID: <261872.c1814235881@nixpkgs.nixlore.dev>
In-Reply-To: <261872@nixpkgs.nixlore.dev>
References: <261872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261872#issuecomment-1814235881
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, @felixsanz, from what I've discussed with the upstream devs, this will most likely be possible only once their new desktop app (as @humancalico mentioned) is decoupled from the code that connects the app to the `hoppscotch.io` servers.

So, essentially, they'll allow a configuration option in the future between self hosting, hoppscotch servers, etc. either through multiple versions of their app, or via in-app options (this is TBD since their desktop app is still in alpha)
