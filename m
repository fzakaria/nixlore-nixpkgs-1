From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrayUtilities: init
Date: Tue, 08 Apr 2025 23:00:06 +0000
Message-ID: <385960.c2787830139@nixpkgs.nixlore.dev>
In-Reply-To: <385960@nixpkgs.nixlore.dev>
References: <385960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385960#issuecomment-2787830139
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Woah rebuilds! Working on reducing that back to a reasonable number ;)

EDIT: It's because I touched `addDriverRunpath` 🙅‍♂️

Walked back changes to `autoFixElfFiles` and its ilk because I wanted to reduce the number of rebuilds. Also because I'm a bit conflicted about it in general.
