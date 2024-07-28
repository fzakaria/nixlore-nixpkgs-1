From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages.ena: 2.12.0 -> 2.12.3; general maintenance
Date: Sun, 28 Jul 2024 09:11:44 +0000
Message-ID: <313941.c2254409849@nixpkgs.nixlore.dev>
In-Reply-To: <313941@nixpkgs.nixlore.dev>
References: <313941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313941#issuecomment-2254409849
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is ready to go.

The patch is by me from https://github.com/amzn/amzn-drivers/issues/313#issuecomment-2254386304

They'll provide a modified version if it in the next release but I prefer not waiting for that.

The XDP support is experimental anyways so most people aren't using this codepath. 

If no complaints I'm gonna merge this
