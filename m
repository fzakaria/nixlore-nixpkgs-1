From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wyoming-openwakeword terminated by signal SIGILL (Illegal instruction)
Date: Mon, 25 Nov 2024 17:04:17 +0000
Message-ID: <358973.c2498568977@nixpkgs.nixlore.dev>
In-Reply-To: <358973@nixpkgs.nixlore.dev>
References: <358973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358973#issuecomment-2498568977
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you post your configuration? Is this a regression from 24.05 to 24.11? What CPU do you run this on? I suspect tensorflow now requires AVX CPU extensions.
