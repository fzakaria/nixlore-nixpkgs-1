From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olympus{,-unwrapped}: init at 25.04.20.01
Date: Fri, 22 Nov 2024 22:14:00 +0000
Message-ID: <309327.c2494958527@nixpkgs.nixlore.dev>
In-Reply-To: <309327@nixpkgs.nixlore.dev>
References: <309327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309327#issuecomment-2494958527
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if you can think of a generic, non-invasive way of bypassing the Steam launch issue upstream, please let me know, and I'll look into getting it merged

I think using `steam://` URL to launch can be a fix. This sounds simple but may have difficulties. I looked into this long time ago and forgot what the difficulties are. Related: EverestAPI/Olympus#94.
