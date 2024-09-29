From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Scarab crashes on startup
Date: Sun, 29 Sep 2024 07:23:26 +0000
Message-ID: <345038.c2381181812@nixpkgs.nixlore.dev>
In-Reply-To: <345038@nixpkgs.nixlore.dev>
References: <345038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345038#issuecomment-2381181812
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange, I was just changing `projectFile` to `Scarab/Scarab.csproj` instead of `Scarab.sln` as a part of another change, and I noticed that this change seemed to fix the issue... Can you confirm? Is this actually the root cause or is this somehow fixing it another way? I'm very confused...
