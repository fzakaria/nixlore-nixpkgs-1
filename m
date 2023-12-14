From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: replace references to matrix-org/synapse with element-hq/synapse
Date: Thu, 14 Dec 2023 16:00:40 +0000
Message-ID: <274088.r1782148232@nixpkgs.nixlore.dev>
In-Reply-To: <274088@nixpkgs.nixlore.dev>
References: <274088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274088#pullrequestreview-1782148232
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

We'll need to backport this to 23.11 as well, otherwise backports of future synapse change will break there.

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
