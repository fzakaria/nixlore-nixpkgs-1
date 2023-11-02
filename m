From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SteamVR 2.0.x not working
Date: Thu, 02 Nov 2023 09:46:24 +0000
Message-ID: <264896.c1790395337@nixpkgs.nixlore.dev>
In-Reply-To: <264896@nixpkgs.nixlore.dev>
References: <264896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264896#issuecomment-1790395337
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd just try it. I'll also see if I can try it the other way around later today.

Just to make sure, you didn't switch/test any updates while the system was on in this boot? Mesa/libdrm is *not* compatible across different versions. If the compositor is running 23.1.7 and SteamVR 23.1.8, complications are expected.
