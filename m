From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.guestfs: 1.40.1 -> 1.40.2; mark broken on 3.13
Date: Tue, 13 May 2025 14:35:22 +0000
Message-ID: <406620.c2876781389@nixpkgs.nixlore.dev>
In-Reply-To: <406620@nixpkgs.nixlore.dev>
References: <406620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406620#issuecomment-2876781389
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shoot. I guess `python3Packages` resolved to 3.12 on my nixpkgs.

Do you have the logs for 3.13? I'm pretty sure we'll need to set it as broken.
