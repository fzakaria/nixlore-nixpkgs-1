From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindiff: init at 8
Date: Mon, 16 Dec 2024 23:41:20 +0000
Message-ID: <359126.c2547143229@nixpkgs.nixlore.dev>
In-Reply-To: <359126@nixpkgs.nixlore.dev>
References: <359126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359126#issuecomment-2547143229
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm slightly confused by the whole ABI discussion. AFAICT, all the bindiff binary does to the UI jar is to launch it via Java, and that's it — the UI jar then calls bindiff the CLI tool in order to get its functionality. An approach where the UI jar is fetched from the binary release should be doable here
