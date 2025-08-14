From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvme-cli: 2.11 -> 2.15
Date: Thu, 14 Aug 2025 17:45:01 +0000
Message-ID: <391309.c3189344926@nixpkgs.nixlore.dev>
In-Reply-To: <391309@nixpkgs.nixlore.dev>
References: <391309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391309#issuecomment-3189344926
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for approving and merging, @wolfgangwalther.

I will add a nixpkgs review invocation even for my own PRs in the future.
Unfortunately, I do not understand r-ryantm enough. I will try to look into letting it successfully update both in one go, but I'd appreciate pointers.

Please keep in mind that this PR was opened 5 months ago for both libnvme and nvme-cli and had been reviewed before. I kept this PR up to date when new releases where cut. It didn't end up being reviewed again until you did.
I think it is important that manually bumping derivations is still a valid and working option.

Is closing the old PR and creating a new one when new versions happen a better choice?
