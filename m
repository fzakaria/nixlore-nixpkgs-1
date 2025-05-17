From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lact: 0.6.0 -> 0.7.4
Date: Sat, 17 May 2025 03:27:57 +0000
Message-ID: <374771.c2888022664@nixpkgs.nixlore.dev>
In-Reply-To: <374771@nixpkgs.nixlore.dev>
References: <374771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374771#issuecomment-2888022664
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But the LACT GUI is horribly broken. It looks like this, does not respond to any input, and outputs Vulkan errors from [GSK](https://en.wikipedia.org/wiki/GTK_Scene_Graph_Kit). 

I suspect this has something to do with plasma. You seem to be loading adwaita theme onto libadwaita, which I remember wasn't a case for the app itself.
