From: "sigonze" <sigonze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: hid-fanatecff
Date: Mon, 20 Jan 2025 11:30:43 +0000
Message-ID: <271117.c2602175874@nixpkgs.nixlore.dev>
In-Reply-To: <271117@nixpkgs.nixlore.dev>
References: <271117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271117#issuecomment-2602175874
X-GitHub-Login: sigonze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still using the code from @PhilT my side and it is still ok. (for instance it worked perfectly on Assetto Corsa Evo yesterday)
I only made few changes to the original code. Only to activate it using an option and to extract the version in json file to make it more convenient for updates.
It is available here: https://github.com/sigonze/nixos-config/tree/main/src/drivers
What is needed are the fanatec.nix file and hid-fanatecff folder.
Hope it will help.
