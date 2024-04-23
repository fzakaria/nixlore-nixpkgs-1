From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.python-novaclient
Date: Tue, 23 Apr 2024 16:32:30 +0000
Message-ID: <306246.c2072881113@nixpkgs.nixlore.dev>
In-Reply-To: <306246@nixpkgs.nixlore.dev>
References: <306246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306246#issuecomment-2072881113
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we want to commit [SuperSandro2000@4cddf2c](https://github.com/SuperSandro2000/nixpkgs/commit/4cddf2c0ccbfe7097ec6901e3493c8c438f914ee) ?

I don't know much about the package but seems reasonable.

> This looks like a bug in `novaclient` itself - Python 3.11.9 changed `argparse.ArgumentParser._get_option_tuples` to return a 4-tuple instead of a 3-tuple, but `novaclient` still expects it to be a 3-tuple.

Maybe we can open an upstream bug for this if not already existent.
