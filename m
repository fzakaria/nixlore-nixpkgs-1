From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdhcoapp: init at 2.0.19
Date: Tue, 16 Apr 2024 22:09:22 +0000
Message-ID: <300051.c2059997948@nixpkgs.nixlore.dev>
In-Reply-To: <300051@nixpkgs.nixlore.dev>
References: <300051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300051#issuecomment-2059997948
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@HannesGitH Im pretty new, so maybe i missed something, but when i test it with nixpkgs-review, the companion app is not detected by default. I have to run `vdhcoapp install` by hand to register it. 
Maybe that is happening automatically if its installed in a nixos config, but if not thats something that should be changed before merging this. Users shouldnt have to run a command by hand to have the software they installed be setup properly.
