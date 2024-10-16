From: "Noodlez1232" <Noodlez1232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] razer-cli: init at 2.2.1
Date: Wed, 16 Oct 2024 18:34:47 +0000
Message-ID: <348822.c2417613357@nixpkgs.nixlore.dev>
In-Reply-To: <348822@nixpkgs.nixlore.dev>
References: <348822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348822#issuecomment-2417613357
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's worth noting that this requires openrazer running. 
Maybe in the future create a module with an option `programs.razer-cli.enable` that will also enable openrazer? Not a blocker though this looks good to me.
