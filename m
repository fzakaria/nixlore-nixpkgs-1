From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python_module/fastapi does not expose the CLI program
Date: Sun, 07 Jul 2024 17:34:13 +0000
Message-ID: <311161.c2212517885@nixpkgs.nixlore.dev>
In-Reply-To: <311161@nixpkgs.nixlore.dev>
References: <311161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311161#issuecomment-2212517885
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it depends whether we want a nixpkgs#fastapi-cli or not (not sure whether it can work with launching fastapi programs using e.g. other Python versions, in which case it might not be very useful)? If so then using toPythonApplication to wrap the code in python-packages would make sense, if not then delete?

Happy to make a PR as well.
