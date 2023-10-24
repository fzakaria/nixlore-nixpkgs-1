From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] github-runner: 2.310.2 -> 2.311.0
Date: Tue, 24 Oct 2023 15:59:07 +0000
Message-ID: <263101.c1777546923@nixpkgs.nixlore.dev>
In-Reply-To: <263101@nixpkgs.nixlore.dev>
References: <263101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263101#issuecomment-1777546923
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I first reviewed the reverted PR, I thought it wouldn't matter. Now, thanks to your comment, I took another look at the diff and I'd say it definitely breaks things if `nodeRuntimes` doesn't contain `"node16"`. Therefore, I added a patch which re-applies the reverted PR if the package is built without `node16`.
