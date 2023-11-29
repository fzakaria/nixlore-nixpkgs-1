From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtypec: init at 0.6.1
Date: Wed, 29 Nov 2023 00:46:49 +0000
Message-ID: <270763.c1831015646@nixpkgs.nixlore.dev>
In-Reply-To: <270763@nixpkgs.nixlore.dev>
References: <270763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270763#issuecomment-1831015646
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Am I doing the right thing to build a cmake subdir that's not included in the parent project?

The current best practice seems to be cd into the subdirectory in preConfigure.

> Any suggestions on what to do about the utils binaries

There should be some cmake options controlling the rpath handling behavior, if that fails, patchelf is also fine.
