From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pueblo: 0.0.8 -> 0.0.9
Date: Fri, 08 Mar 2024 07:46:33 +0000
Message-ID: <294218.c1985205370@nixpkgs.nixlore.dev>
In-Reply-To: <294218@nixpkgs.nixlore.dev>
References: <294218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294218#issuecomment-1985205370
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a 2nd thought, this may trigger too many rebuilds, and I'm not even sure if it correct to do so, because upstream seems to have stop using distutils a long time ago, at https://github.com/apache/arrow/pull/9849 so I don't understand why `python312Packages.pyarrow` fails to build that way.. I removed the commit I added previously.
