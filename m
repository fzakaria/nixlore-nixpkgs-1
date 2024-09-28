From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Scarab crashes on startup
Date: Sat, 28 Sep 2024 18:43:48 +0000
Message-ID: <345038.c2380861713@nixpkgs.nixlore.dev>
In-Reply-To: <345038@nixpkgs.nixlore.dev>
References: <345038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345038#issuecomment-2380861713
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've bisected the issue to d3ca5027fabc6f3c8df7849fcbb7afaa3903c17b, part of #327651. I'll mention @corngood to see if they have any idea why this is the case...
