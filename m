From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos-option: cleanup and linting
Date: Tue, 19 Nov 2024 07:25:33 +0000
Message-ID: <355748.c2484884228@nixpkgs.nixlore.dev>
In-Reply-To: <355748@nixpkgs.nixlore.dev>
References: <355748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355748#issuecomment-2484884228
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe nothing in this pull request complicates the completion of the other pull request. Therefore, I don't see a strong justification for delaying these maintenance fixes to the current implementation while waiting for a rewrite that hasn't yet been widely tested.

If it's really just a matter of an hour, I would suggest just finishing it, especially since the actual reason for you being against it is the dependency of nix rather the content of this pull request. 

With that in mind, I propose moving forward with merging this pull request within the next two weeks unless there are strong objections from NixOS maintainer or the other pull requests gets merged first.

cc @NixOS/nix-team
