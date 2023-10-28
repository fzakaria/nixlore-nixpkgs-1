From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Rebuildable system & appliance
Date: Sat, 28 Oct 2023 08:25:49 +0000
Message-ID: <263462.c1783746420@nixpkgs.nixlore.dev>
In-Reply-To: <263462@nixpkgs.nixlore.dev>
References: <263462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263462#issuecomment-1783746420
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-rebuild` should probably detect when it's built a system that can't be switched to, and provide a helpful error message in such a case. I'm not sure how important that is for this PR though.
