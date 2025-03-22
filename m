From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npins: 0.2.4 -> 0.3.0
Date: Sat, 22 Mar 2025 21:01:13 +0000
Message-ID: <389960.c2745701595@nixpkgs.nixlore.dev>
In-Reply-To: <389960@nixpkgs.nixlore.dev>
References: <389960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389960#issuecomment-2745701595
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bumped the minor version, which according to SemVer allows for breaking changes, because I simply can't guarantee the absence of breaking behavior changes. Especially since this is a CLI application and I am unsure what exactly the version compatibility contract entails. Especially, the CLI parser had a major bump and the order and scope of some flags has changed, which might result in constellations where a command wouldn't run anymore with the update.

I'm not strictly against a backport btw, just uncertain as to how strict our policies are
