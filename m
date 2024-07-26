From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages: fix under strictDeps
Date: Fri, 26 Jul 2024 00:59:58 +0000
Message-ID: <329977.c2251759644@nixpkgs.nixlore.dev>
In-Reply-To: <329977@nixpkgs.nixlore.dev>
References: <329977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329977#issuecomment-2251759644
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Supersedes #329822, includes #318226 and #324951 so should be merged after those.

thanks for fixing! could #318226 and #324951 get dropped from the change set and then this just merged into staging? the changes you made should be fine with or without the fixed cmake. i've made some modifications to #318226 in the interface into cmake which probably will cause conflicts with this PR when merged
