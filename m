From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jetbrains.plugins.addPlugins
Date: Sat, 29 Mar 2025 17:52:30 +0000
Message-ID: <394070.c2763904362@nixpkgs.nixlore.dev>
In-Reply-To: <394070@nixpkgs.nixlore.dev>
References: <394070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394070#issuecomment-2763904362
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That will most probably be caused by me, as I did most of the last backports. It was no bad intention, but it is difficult to check for every plugin + IDE combination. However, I will try my best to include more plugins into my tests to mitigate.
Could you please try #393659? I hope this fixes the problems currently arising with the plugins.
