From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firecracker: 1.9.1 -> 1.10.1
Date: Mon, 13 Jan 2025 18:41:02 +0000
Message-ID: <373359.c2587921042@nixpkgs.nixlore.dev>
In-Reply-To: <373359@nixpkgs.nixlore.dev>
References: <373359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373359#issuecomment-2587921042
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> which looks kinda off... 😬 Do I still do it?

I agree, it doesn't look the best. I'm not sure if passing nixfmt is mandatory at this point, so if it isn't, then leaving as-is is probably fine.

Either way, this bump/your changes work pass my testing too, so I'll give this a +1 from me, and await feedback from someone who knows more about nixfmt requirements.
