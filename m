From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/eval: fix maintainer requests
Date: Fri, 03 Jan 2025 14:35:42 +0000
Message-ID: <370456.c2569314317@nixpkgs.nixlore.dev>
In-Reply-To: <370456@nixpkgs.nixlore.dev>
References: <370456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370456#issuecomment-2569314317
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GGG-KILLER I think it's better to show those errors, because it could also happen that it fails for a reason other than the user not being a collaborator, e.g. if GitHub is down. Without the error message we couldn't distinguish between the causes.
