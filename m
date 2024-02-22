From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Corretto build fails on macos
Date: Thu, 22 Feb 2024 07:46:21 +0000
Message-ID: <290341.c1958876645@nixpkgs.nixlore.dev>
In-Reply-To: <290341@nixpkgs.nixlore.dev>
References: <290341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290341#issuecomment-1958876645
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have access to macos. Seems like it should actually be `packaging` (see [here](https://github.com/corretto/corretto-11/blob/develop/installers/mac/tar/build.gradle#L158)) instead of `packageBuildResults`.
