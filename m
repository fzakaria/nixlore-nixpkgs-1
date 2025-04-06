From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-comp: remove useXWayland option
Date: Sun, 06 Apr 2025 11:00:38 +0000
Message-ID: <395817.c2781364035@nixpkgs.nixlore.dev>
In-Reply-To: <395817@nixpkgs.nixlore.dev>
References: <395817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395817#issuecomment-2781364035
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> to avoid PATH pollution of system action keybinds

I am not sure what that means? Could you explain? 

If the only worry is about path pollution, then it's not too important and we can remove the override.

Another solution I would mention is to have a `cosmic-comp-unwrapped` then wrap with xwayland to create a `cosmic-comp` package (seems to be the standard method in Nixpkgs). We can use the unwrapped package in the module, if it's needed.
