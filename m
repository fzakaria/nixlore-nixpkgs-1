From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libui: use `g_strcasecmp` instead of `strcasecmp`
Date: Thu, 30 Jan 2025 12:36:12 +0000
Message-ID: <375584.c2624391458@nixpkgs.nixlore.dev>
In-Reply-To: <375584@nixpkgs.nixlore.dev>
References: <375584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375584#issuecomment-2624391458
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It does not include strings.h, which is where POSIX defines the function to be
> Or, if the package is really dependent on glibc, we also need to add an appropriate broken condition.

this seems like a silly argument and I am withdrawing from the conversation -- I don't really care how this gets fixed.
