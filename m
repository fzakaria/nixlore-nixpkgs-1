From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] devtoolbox: init at 1.1.1 (and dependencies)
Date: Wed, 20 Mar 2024 14:25:09 +0000
Message-ID: <295583.c2009700051@nixpkgs.nixlore.dev>
In-Reply-To: <295583@nixpkgs.nixlore.dev>
References: <295583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295583#issuecomment-2009700051
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can you submit the patch upstream?

The upstream will eventually update the version of ramel_yaml, and they will change it at that time. The problem is that the ramel_yaml version they rely on is incompatible with the version in nixpkgs. The patch I wrote just makes it work, which may not be good enough, and upstream may not have plans to update it at this time.

> there seem to be tests for the python modules, can you add `pytestCheckHook` and run the tests?

Okay, I'll try it.
