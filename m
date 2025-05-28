From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librewolf-unwrapped: 138.0.4-1 -> 139.0-1, adopt
Date: Wed, 28 May 2025 19:55:11 +0000
Message-ID: <411847.c2917453999@nixpkgs.nixlore.dev>
In-Reply-To: <411847@nixpkgs.nixlore.dev>
References: <411847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411847#issuecomment-2917453999
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built the upstream commit `e2807b320bc69879b13ccbb12440bda35706f15a` yesterday and that worked:
![image](https://github.com/user-attachments/assets/59fc5fff-1690-483b-bfe0-954d9cd336a0)

search engine policeis are now supported in upstream mainline firefox, LW dropped that patch - it still works.
Most other things are basically the same as mainline ff 138 -> 139.
No commit has happened since i last built, but the tagged release obviously gets a different FOD hash so i am doing one last recompile to make sure.
