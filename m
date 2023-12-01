From: "JRMurr" <JRMurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.fileset` should have a way to filter directories
Date: Fri, 01 Dec 2023 15:04:43 +0000
Message-ID: <271307.c1836271984@nixpkgs.nixlore.dev>
In-Reply-To: <271307@nixpkgs.nixlore.dev>
References: <271307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271307#issuecomment-1836271984
X-GitHub-Login: JRMurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would love to have a way to do this!

I'm slightly partial to the `directoryFilter (dir: dir.name == "target") ./.`, I do see how it can be confusing though.

Maybe we could change the name slightly to be something like `directoryKeepIf (dir: dir.name == "target") ./.` to better indicate what its doing?
