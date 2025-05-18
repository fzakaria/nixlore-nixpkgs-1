From: "JollyDevelopment" <JollyDevelopment@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] comictagger: init at 1.5.5
Date: Sun, 18 May 2025 17:13:18 +0000
Message-ID: <361155.c2889104234@nixpkgs.nixlore.dev>
In-Reply-To: <361155@nixpkgs.nixlore.dev>
References: <361155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361155#issuecomment-2889104234
X-GitHub-Login: JollyDevelopment
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jwillikers I'm not sure if its ok to just commit to another persons branch, so I went ahead and put a working unrar2-cffi file on my branch here: https://github.com/JollyDevelopment/nixpkgs/blob/jollydev/comictagger-init-1p5p5-00/pkgs/development/python-modules/unrar2-cffi/default.nix

That builds and passes all the tests by pulling the missing .rar files so the pytest passes. See if it makes sense to you. Thanks for letting me pitch in, its been fun learning nixpkgs!
