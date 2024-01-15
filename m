From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: fix build for rust v1.75
Date: Mon, 15 Jan 2024 14:37:26 +0000
Message-ID: <281023.c1892295223@nixpkgs.nixlore.dev>
In-Reply-To: <281023@nixpkgs.nixlore.dev>
References: <281023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281023#issuecomment-1892295223
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the modifications in the patch are already part of the master branch but not part of the rc branch which we use. For now I have made the patch myself but a better solution would be to have @yaleman backport https://github.com/kanidm/kanidm/commit/dbf476fe5ea2c120dff9a85e552be9f898c69ce7 into the branch we use.

On another note, the VM tests are broken and get stuck due to a missing path to a bash shell, can anyone take a look at that?
