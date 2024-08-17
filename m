From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: _2ship2harkinian
Date: Sat, 17 Aug 2024 13:43:12 +0000
Message-ID: <335171.c2294863667@nixpkgs.nixlore.dev>
In-Reply-To: <335171@nixpkgs.nixlore.dev>
References: <335171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335171#issuecomment-2294863667
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the report. Yes, `pkg-config` should be in `nativeBuildInputs`, whoops. Something in the recent staging-next merge must be checking for this now.

- yes, cmake strictDeps were fixed: https://github.com/NixOS/nixpkgs/pull/318226

i did fix a bunch of packages but missed this one...
