From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] clickhouse: add patch for CVE-2024-22412
Date: Mon, 08 Apr 2024 20:04:33 +0000
Message-ID: <302126.c2043549817@nixpkgs.nixlore.dev>
In-Reply-To: <302126@nixpkgs.nixlore.dev>
References: <302126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302126#issuecomment-2043549817
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I'm not following. This is a PR to our (NixOS's) stable branch (release-23.11) which is still on clickhouse 23.10.5.20. We intend to keep clickhouse at version 23.10.5.20 on this branch until we EOL it in July. The reason for the manually adjusted patch was upstream have not done a backport for 23.10.x (not that I expect them to - it is a `-stable` release, not `-lts`).

Our (NixOS's) unstable branch is now bumped to clickhouse 24.3.2.23 which includes a fix for CVE-2024-22412 (which is the only reason I was trying to bump it in the first place). 

I'm not sure whose main branch or whose pipelines you're referring to.
