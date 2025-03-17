From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nexusmods-app: 0.7.3 -> 0.8.2
Date: Mon, 17 Mar 2025 23:00:11 +0000
Message-ID: <388999.c2731140003@nixpkgs.nixlore.dev>
In-Reply-To: <388999@nixpkgs.nixlore.dev>
References: <388999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388999#issuecomment-2731140003
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't notice at first, but due to https://github.com/NixOS/nixpkgs/issues/389194 the deps.json file wasn't updated when I bumped from 0.8.0 to 0.8.2. I'll cherry-pick the fix locally and re-run.

EDIT: it seems it _really_ was a no-op. Applying the fix locally and re-generating deps.json did not change anything. I _did_ need the fix to re-gen deps for 5830a4ea7db09035f2eadcc3b31cc9fd71f69fbb though.
