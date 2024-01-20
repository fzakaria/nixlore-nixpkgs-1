From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.pylint-plugin-utils: 0.7 -> 0.8.2, python311Packages.pylint-django: refactor
Date: Sat, 20 Jan 2024 19:19:52 +0000
Message-ID: <282373.c1902244734@nixpkgs.nixlore.dev>
In-Reply-To: <282373@nixpkgs.nixlore.dev>
References: <282373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282373#issuecomment-1902244734
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`requirements-detector` fails because `astroid<3.0,>=2.0`. This will be fixed in an additional PR.
