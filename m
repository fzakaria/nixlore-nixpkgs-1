From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cortex-command-community-project: init at 6.2.2
Date: Mon, 21 Apr 2025 19:32:32 +0000
Message-ID: <400403.r2782080194@nixpkgs.nixlore.dev>
In-Reply-To: <400403@nixpkgs.nixlore.dev>
References: <400403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400403#pullrequestreview-2782080194
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds and runs, but I get a `rm: remove write-protected regular file '/tmp/CCCP.RqFrk3aDP/Data'?` message after running it. I'm not sure if that's intended. Still, seems alright for an init PR.

Reviewed-by: SigmaSquadron <SigmaSquadron@users.noreply.github.com>
