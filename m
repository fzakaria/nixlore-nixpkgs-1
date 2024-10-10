From: "FabianRig" <FabianRig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] technitium-dns-server: 13.0.1 -> 13.0.2
Date: Thu, 10 Oct 2024 19:28:17 +0000
Message-ID: <347721.c2405879998@nixpkgs.nixlore.dev>
In-Reply-To: <347721@nixpkgs.nixlore.dev>
References: <347721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347721#issuecomment-2405879998
X-GitHub-Login: FabianRig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your PR. Unfortunately, I currently don't have access to my normal system so I could just do a brief visual check. 

From what I can see, the underlying library had changes, too. The lastest commit from https://github.com/TechnitiumSoftware/TechnitiumLibrary/commits/master/ should be https://github.com/TechnitiumSoftware/TechnitiumLibrary/releases/tag/dns-server-v13.0.2. And actually, the author started using tags so we could refer to them.
