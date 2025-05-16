From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-security: 5.6.1 -> 5.6.2
Date: Fri, 16 May 2025 04:59:37 +0000
Message-ID: <407518.c2885637899@nixpkgs.nixlore.dev>
In-Reply-To: <407518@nixpkgs.nixlore.dev>
References: <407518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407518#issuecomment-2885637899
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we drop the test dependency pony, or at least make it conditional on `pythonOlder "3.13"`, so flask-security also builds with Python 3.13? See https://github.com/ponyorm/pony/issues/729 and https://github.com/pallets-eco/flask-security/blob/5.6.2/pyproject.toml#L78.
