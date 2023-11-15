From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: port catch-conflicts to importlib.metadata
Date: Wed, 15 Nov 2023 15:16:01 +0000
Message-ID: <262548.c1812726139@nixpkgs.nixlore.dev>
In-Reply-To: <262548@nixpkgs.nixlore.dev>
References: <262548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262548#issuecomment-1812726139
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Restoring the old hook in #267669 

> We can't use pathlib2 and importlib_metadata backports?

Not willing to interact with python2 in a more constructive manner.
