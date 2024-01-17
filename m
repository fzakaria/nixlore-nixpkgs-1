From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.21.3 -> 1.21.4
Date: Wed, 17 Jan 2024 14:56:22 +0000
Message-ID: <281543.c1895981913@nixpkgs.nixlore.dev>
In-Reply-To: <281543@nixpkgs.nixlore.dev>
References: <281543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281543#issuecomment-1895981913
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The corresponding PR that fixed it is https://github.com/go-gitea/gitea/pull/28765 and the bug got introduced in https://github.com/go-gitea/gitea/commit/18de83b2a3fc120922096b7348d6375094ae1532#diff-a13c89f8dad46c17e7d8e0200b1716954e4bb6436bf447ce159be7297992368bR1023 which is part of 1.20. So we would need a minor version bump for stable as there is no update to 1.20. Also there are other security fixes which likely didn't get backported, either.
