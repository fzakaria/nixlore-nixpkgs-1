From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rimsort: init at 1.0.6.2-hf-unstable-2024-04-26
Date: Mon, 22 Apr 2024 23:25:59 +0000
Message-ID: <304943.c2071115207@nixpkgs.nixlore.dev>
In-Reply-To: <304943@nixpkgs.nixlore.dev>
References: <304943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304943#issuecomment-2071115207
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ok as hacky as some of it is i think everything is working for me now. will have to wait for twsta i guess to see if not running rimsort from steam is cause of some of the other issues

![image](https://github.com/NixOS/nixpkgs/assets/97130632/d1c5a9b3-be63-42f7-b97f-a6f5a51b9cb7)
It needs to be symlinked as well, also I think making this into a programs.rimsort module makes sense since some users dont need SteamCMD and such.
