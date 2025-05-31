From: "HackingPheasant" <HackingPheasant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libadwaita: increase tests timeout to 300 seconds
Date: Sat, 31 May 2025 05:22:30 +0000
Message-ID: <409346.c2924325972@nixpkgs.nixlore.dev>
In-Reply-To: <409346@nixpkgs.nixlore.dev>
References: <409346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409346#issuecomment-2924325972
X-GitHub-Login: HackingPheasant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Git push to origin failed for staging-25.05 with exitcode 1

Does this mean this pull request hasn't been backported? 
As I'm currently running into this issue on my end when I'm trying to ` nixos-rebuild switch --upgrade` after changing from  NixOS 24.11 -> 25.05

Also looked at the CI logs for this and seems like the same issue is still present there, visible on the only build Job that didn't error out because the nix daemon crashed (?).
