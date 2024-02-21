From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inochi-creator: init at 0.8.4, inochi-session: init at 0.8.3
Date: Wed, 21 Feb 2024 22:47:56 +0000
Message-ID: <288841.c1958209259@nixpkgs.nixlore.dev>
In-Reply-To: <288841@nixpkgs.nixlore.dev>
References: <288841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288841#issuecomment-1958209259
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Woah great job on this! I was thinking of implementing something similar to this down the track; some of these D programs require great quantities of dub packages which makes them very difficult to package. Thanks a ton for putting this effort in. :smiley:

Down in `buildDubPackage` I think you should specify the compiler to use with `--compiler` when you call `dub build` just to be more explicit. Also remove the excessive use of pname for reasons stated in #277994.
