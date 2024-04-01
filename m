From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis-bin: init at 5.0.0
Date: Mon, 01 Apr 2024 13:00:42 +0000
Message-ID: <296679.c2029723713@nixpkgs.nixlore.dev>
In-Reply-To: <296679@nixpkgs.nixlore.dev>
References: <296679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296679#issuecomment-2029723713
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Documentation for other NixOS modules tends to simply mention "this should be a path outside the Nix store" rather than pointing users to a specific tool. I think this is important to avoid confusion for new users: if you have a single machine, there is nothing wrong with simply installing the file and making a backup copy by hand.
