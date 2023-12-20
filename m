From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] louvre: init at 1.1.0-1
Date: Wed, 20 Dec 2023 15:19:17 +0000
Message-ID: <269247.r1791118944@nixpkgs.nixlore.dev>
In-Reply-To: <269247@nixpkgs.nixlore.dev>
References: <269247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269247#pullrequestreview-1791118944
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, sorry for the trouble, one last thing you should add meta.mainProgram so `nix run` adn `lib.getExe` know what the default binary is.
