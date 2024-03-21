From: "MordragT" <MordragT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gamescope: Does not work with lutris
Date: Thu, 21 Mar 2024 09:50:22 +0000
Message-ID: <292620.c2011777741@nixpkgs.nixlore.dev>
In-Reply-To: <292620@nixpkgs.nixlore.dev>
References: <292620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292620#issuecomment-2011777741
X-GitHub-Login: MordragT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven't experienced any issues, however I did notice there was an issue with vkCreateDevice obtaining a high priority queue so not sure if the niceness actually is working, but it bypassed the error and gamescope doesn't state that it doesn't have cap_sys_nice... This could be due to my use of chaotic nyx mesa_git or my older polaris card.

Thanks for ure workaround I am pretty confident that the vkCreateDevice is from mesa-git I got that same error also on mesa git. I am wondering whether it would be sufficient to add the renice capability instead of all, have you tried that ? Otherwise I will try that in the following days when I find time
