From: "AppleSeedTrees" <AppleSeedTrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Microsoft Edge Sidebar and copilot doesn't work
Date: Sun, 27 Oct 2024 14:11:43 +0000
Message-ID: <345125.c2440039909@nixpkgs.nixlore.dev>
In-Reply-To: <345125@nixpkgs.nixlore.dev>
References: <345125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345125#issuecomment-2440039909
X-GitHub-Login: AppleSeedTrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured it out. The HubApps file is missing in ~/.config/microsoft-edge/Default. I copied the file from another computer running windows; C:\Users\[USER]\AppData\Local\Microsoft\Edge\User_Data\Default ;  and that fixed the side-bar and Co-Pilot. I can use Drop, co-pilot and everything again. I am not sure why that file is missing on all the Linux installs now. Hope this helps.
