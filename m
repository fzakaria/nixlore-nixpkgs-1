From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] darwin.system_cmds: 735.50.6 -> 970.0.4
Date: Sun, 17 Mar 2024 03:00:50 +0000
Message-ID: <296321.c2002288609@nixpkgs.nixlore.dev>
In-Reply-To: <296321@nixpkgs.nixlore.dev>
References: <296321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296321#issuecomment-2002288609
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a comment explaining the choice to use a vendored `meson.build`. As other _cmds get bumped, I’ll probably just copy and adapt it to them. Honestly, I just really hate dealing with xcbuild and Xcode projects.
