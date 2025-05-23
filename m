From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [DO NOT MERGE]nixosTests.limine: change to secureboot (not camel case)
Date: Fri, 23 May 2025 09:16:13 +0000
Message-ID: <409834.c2903810847@nixpkgs.nixlore.dev>
In-Reply-To: <409834@nixpkgs.nixlore.dev>
References: <409834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409834#issuecomment-2903810847
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I hate how I am not able to find out why this is failing on only GHA runners.

I guess GHA runners does not properly support `virtualisation.useSecureBoot = true;`
