From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Temporarily bring back multi-user -> network-online
Date: Thu, 25 Jan 2024 20:36:24 +0000
Message-ID: <283818.c1910959054@nixpkgs.nixlore.dev>
In-Reply-To: <283818@nixpkgs.nixlore.dev>
References: <283818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283818#issuecomment-1910959054
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I've redone this to only revert the part that needs to be reverted. All the rest of the original PR is good even without this part.
