From: "thom-cameron" <thom-cameron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_VST2_plugins_from_nixpkgs_can=E2=80=99t_be_opened_in_Ardour?=
Date: Thu, 16 May 2024 09:46:29 +0000
Message-ID: <310307.c2114722952@nixpkgs.nixlore.dev>
In-Reply-To: <310307@nixpkgs.nixlore.dev>
References: <310307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310307#issuecomment-2114722952
X-GitHub-Login: thom-cameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi guys, thanks for taking the time to look into this issue. 

You're right about the shared library not being a plugin - this was a red herring that was stopping me from understanding the problem. 

I just added `~/.nix-profile/lib/vst` to my plugin search path and everything I was missing has now loaded in successfully. Thank you!

To prevent other users from experiencing this problem (and possibly me if I change systems and forget this fix), can this path be added to the list that the nixpkgs patch adds to ardour?
