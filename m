From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dia: use wrapGAppsHook to make open dialog not segfault
Date: Wed, 08 Nov 2023 20:59:02 +0000
Message-ID: <266330.c1802664966@nixpkgs.nixlore.dev>
In-Reply-To: <266330@nixpkgs.nixlore.dev>
References: <266330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266330#issuecomment-1802664966
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@de11n can you provide a commit to reproduce segfault ? I just tried on master 023b99e916150bf68483d97be72ec03bdc8a9ac7 and saving / opening a file didn't produce a segfault for me
