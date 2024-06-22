From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: fix service reload to restart
Date: Sat, 22 Jun 2024 11:32:15 +0000
Message-ID: <321673.c2183991889@nixpkgs.nixlore.dev>
In-Reply-To: <321673@nixpkgs.nixlore.dev>
References: <321673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321673#issuecomment-2183991889
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol I guess I'd just like some other people's view/opinion on the restart-issue?

If we agree that it doesn't matter to disrupt service, because we're not supporting HA anyway, then I'm fine with merging :)
