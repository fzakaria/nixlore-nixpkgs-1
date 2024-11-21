From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tk: fix x64 darwin build
Date: Thu, 21 Nov 2024 06:39:40 +0000
Message-ID: <357765.c2490192922@nixpkgs.nixlore.dev>
In-Reply-To: <357765@nixpkgs.nixlore.dev>
References: <357765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357765#issuecomment-2490192922
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

eh. I think moving to apple-sdk_11 is a breaking change for some users on x64 darwin so went with the first option. given that 8.5 and 9.0 are already listed as broken the change doesn't effect them.
