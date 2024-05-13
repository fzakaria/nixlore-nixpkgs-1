From: "pathob" <pathob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.tuya_local: init at 2024.5.2
Date: Mon, 13 May 2024 08:38:58 +0000
Message-ID: <311281.c2106980763@nixpkgs.nixlore.dev>
In-Reply-To: <311281@nixpkgs.nixlore.dev>
References: <311281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311281#issuecomment-2106980763
X-GitHub-Login: pathob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @rhoriguchi @pathob Do we need both localtuya and tuya_local or can we replace one with the other?

@mweinelt For now I would recommend having both. While Tuya Local is currently being developed much more actively, LocalTuya has more stars on GitHub. In the long term, it is possible that one component will make the other obsolete, and that currently to me seems to be Tuya Local, but I don't want to go too far out on a limb here...
