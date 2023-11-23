From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Ensure all jobset attributes evaluate, and check that in CT
Date: Thu, 23 Nov 2023 14:22:47 +0000
Message-ID: <269356.c1824520057@nixpkgs.nixlore.dev>
In-Reply-To: <269356@nixpkgs.nixlore.dev>
References: <269356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269356#issuecomment-1824520057
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand it correctly, this injects a magic attribute `recurseForRelease` into all package sets, similarly to `recurseIntoAttrs`. I already dislike `recurseIntoAttrs` for many reasons, so I'd like to know if there are other solutions to achieve the same goal. For example, could this be merged with `recurseIntoAttrs` by making the latter more than just a boolean?

Could you please explain the intended semantics of `recurseForRelease`, and its interactions with `recurseIntoAttrs`? What are the maintenance requirements and plans for this, where will this be documented?
