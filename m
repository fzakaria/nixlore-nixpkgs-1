From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linien: init at 1.0.0
Date: Thu, 23 Nov 2023 04:20:44 +0000
Message-ID: <269358.r1745680999@nixpkgs.nixlore.dev>
In-Reply-To: <269358@nixpkgs.nixlore.dev>
References: <269358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269358#pullrequestreview-1745680999
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

overall, i think there no point of exposing python libraries in pkgs/by-name since they wont be able to be used in python.pkgs

this is a bit of a new ground for me, ( and i assume many others )

some options:

- move library bits into python-modules (  either import them in apps here, or move everything there and use toPythonApplication in pkgs/by-name
- only expose applications in pkgs/by-name
