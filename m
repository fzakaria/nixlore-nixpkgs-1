From: "NiklasVousten" <NiklasVousten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding crab hole
Date: Wed, 27 Nov 2024 17:38:09 +0000
Message-ID: <341598.c2504441640@nixpkgs.nixlore.dev>
In-Reply-To: <341598@nixpkgs.nixlore.dev>
References: <341598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341598#issuecomment-2504441640
X-GitHub-Login: NiklasVousten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback

The idea for the extensive options came from other service. This would have the advantage of type checking.
Furthermore those options will then be listed on the option search, which will probably be the first resource to check. And thus the upstream documentation might not be needed for the first setup.

Not sure if this is the best approach, but I think deployment is faster, if the nix evaluations fails first. Otherwise you have to check the service, which at some point probably has to be done anyway.
