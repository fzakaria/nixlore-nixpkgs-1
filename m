From: "xytovl" <xytovl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.19
Date: Wed, 05 Jun 2024 15:24:00 +0000
Message-ID: <316975.c2150349150@nixpkgs.nixlore.dev>
In-Reply-To: <316975@nixpkgs.nixlore.dev>
References: <316975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316975#issuecomment-2150349150
X-GitHub-Login: xytovl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, might it make sense to patch `wivrn` to use the latest version of `monado` instead?

I do not recommend it, updating monado often requires changes in WiVRn itself, see latest updates on dev branch:
https://github.com/Meumeu/WiVRn/commit/27235d3ea79497c284fcd0961d2e7ea822f1a70a
https://github.com/Meumeu/WiVRn/commit/eaf6efda72a6315f39e36f9083e5b5b3bf37ec7a
https://github.com/Meumeu/WiVRn/commit/41044fe0125df226c12e6dd0956eb712187f9562 (which didn't require any change).

You may backport those changes if you wish, but you may not always have a compatible version.
