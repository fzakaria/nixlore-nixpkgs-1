From: "lavafroth" <lavafroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages: get rid of uses of nose
Date: Fri, 26 Jul 2024 10:34:03 +0000
Message-ID: <326513.c2252473566@nixpkgs.nixlore.dev>
In-Reply-To: <326513@nixpkgs.nixlore.dev>
References: <326513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326513#issuecomment-2252473566
X-GitHub-Login: lavafroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[`pyrfc3339`](https://github.com/kurtraschke/pyRFC3339) needs patching to drop nose. Last commit was 5 years ago. Python 3.2+ appears to have support for this natively (see [here](https://stackoverflow.com/questions/8556398/generate-rfc-3339-timestamp-in-python#8556555)).
The builtin `dateutil` module supports parsing an RFC3339 timestamp back.
Should we drop it?
