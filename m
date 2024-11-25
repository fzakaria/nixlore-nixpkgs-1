From: "Elinvention" <Elinvention@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wyoming-openwakeword terminated by signal SIGILL (Illegal instruction)
Date: Mon, 25 Nov 2024 17:20:45 +0000
Message-ID: <358973.c2498606708@nixpkgs.nixlore.dev>
In-Reply-To: <358973@nixpkgs.nixlore.dev>
References: <358973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358973#issuecomment-2498606708
X-GitHub-Login: Elinvention
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's a regression from 24.05 to 24.11. Indeed I'm using an old CPU (Intel(R) Pentium(R) Silver J5005 CPU @ 1.50GHz) and it doesn't support AVX extensions, but as you suspected tensorflow now requires those extensions.
