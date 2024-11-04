From: "Ekaist" <Ekaist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Microsoft Edge Sidebar and copilot doesn't work
Date: Mon, 04 Nov 2024 16:20:01 +0000
Message-ID: <345125.c2455143531@nixpkgs.nixlore.dev>
In-Reply-To: <345125@nixpkgs.nixlore.dev>
References: <345125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345125#issuecomment-2455143531
X-GitHub-Login: Ekaist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I figured it out. The HubApps file is missing in ~/.config/microsoft-edge/Default. I copied the file from another computer running windows; C:\Users[USER]\AppData\Local\Microsoft\Edge\User_Data\Default ; and that fixed the side-bar and Co-Pilot. I can use Drop, co-pilot and everything again. I am not sure why that file is missing on all the Linux installs now. Hope this helps.

Confirmed that worked for me as well. I got that file from another computer I have. Thanks !!
Edge: Version 130.0.2849.56 (Official build) (64-bit)
OS: Ubuntu 24.04.1 LTS x86_64
