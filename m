From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aegisub: 3.3.3 -> 3.4.0
Date: Thu, 28 Nov 2024 08:40:42 +0000
Message-ID: <359027.c2505548632@nixpkgs.nixlore.dev>
In-Reply-To: <359027@nixpkgs.nixlore.dev>
References: <359027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359027#issuecomment-2505548632
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC [that commit was reverted in the fork to fix IME input](https://github.com/arch1t3cht/Aegisub/issues/91). Unfortunately [it uses private symbols from wxWidgets](https://github.com/arch1t3cht/Aegisub/issues/154) which causes linking to fail when using a non-bundled version. I worked around this [by using the bundled wx on Darwin](https://gist.github.com/al3xtjames/27c87c36cbbd2245eb46213bf5b9f563#file-aegisub-nix-L59), though this isn't ideal...

(Looks like we collided).
