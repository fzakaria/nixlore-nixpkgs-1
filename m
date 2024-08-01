From: "dvaerum" <dvaerum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cobang: add support for aarch64-linux
Date: Thu, 01 Aug 2024 23:59:12 +0000
Message-ID: <326368.c2264239414@nixpkgs.nixlore.dev>
In-Reply-To: <326368@nixpkgs.nixlore.dev>
References: <326368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326368#issuecomment-2264239414
X-GitHub-Login: dvaerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I hope I understood your instructions correctly 😇

@superherointj 
Looks like I misunderstood something or there is another problem :confused: 

It seems the check `exp-nixf-tidy-check` failed because I removed `disabled = pythonAtLeast "3.12";` should I changed it to `disabled = false` because `false` seems to be the default value according to [dream2nix](https://dream2nix.dev/reference/buildPythonPackage/#buildpythonpackagedisabled) and the check `exp-nixf-tidy-check` seems to complain because `disabled` is not defined.
If I have understood this correct
