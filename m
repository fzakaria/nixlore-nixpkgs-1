From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers: fix IDs and update github handles
Date: Sun, 29 Oct 2023 01:39:45 +0000
Message-ID: <264035.c1783971919@nixpkgs.nixlore.dev>
In-Reply-To: <264035@nixpkgs.nixlore.dev>
References: <264035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264035#issuecomment-1783971919
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the principle of least merge conflict is a good stance. Maintainers are however welcome to themselves treewide change their `maintainers.<attribute>`.

I decided not to drop any maintainer in this PR, even though there were candidates. I think we should discuss whether it is acceptable to drop removed accounts from `maintainer-list.nix` or not at all. Git is not the only info they provide.
