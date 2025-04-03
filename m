From: "Jasper-Ben" <Jasper-Ben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kas: No such file or directory: 'git'
Date: Thu, 03 Apr 2025 09:52:17 +0000
Message-ID: <383907.c2775137421@nixpkgs.nixlore.dev>
In-Reply-To: <383907@nixpkgs.nixlore.dev>
References: <383907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383907#issuecomment-2775137421
X-GitHub-Login: Jasper-Ben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wouldn't expect kas to work outside such an environment.

Personally, I would tend to disagree. I'd expect that a software packaged in nixpkgs would also run on NixOS. there are mechanisms in place (i.e. FHS) to make this work

> maybe it could be packaged to run in FHS

looking at other packages that are unable to run in a non-FHS environment but still work ootb on NixOS (e.g. steam) this would probably be the right approach, although I am not an expert on packaging for nix. Might look into it.
