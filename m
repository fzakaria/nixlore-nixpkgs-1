From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: debugpy halts any build at the check phase
Date: Thu, 18 Jan 2024 13:53:14 +0000
Message-ID: <262000.c1898522768@nixpkgs.nixlore.dev>
In-Reply-To: <262000@nixpkgs.nixlore.dev>
References: <262000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262000#issuecomment-1898522768
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still running into this, no matter how often I update my flake inputs...
Not sure what it even is a dependency of, but seems like the `pytestCheckPhase` of `python3.10-debugpy-1.8.0` just does not finish 🫤
