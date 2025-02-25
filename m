From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kazumi: 1.5.1 -> 1.5.4
Date: Tue, 25 Feb 2025 20:22:29 +0000
Message-ID: <377626.c2683199665@nixpkgs.nixlore.dev>
In-Reply-To: <377626@nixpkgs.nixlore.dev>
References: <377626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377626#issuecomment-2683199665
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ofborg is the result from a month ago.

So, I just double checked: It was broken on master before this merge already, because of the new broken-symlink-hook.

This PR is an update that builds without that hook as proven by ofborg, so good to merge.

Yes, the package still needs to be fixed, but that doesn't make this PR any worse.

> I don't understand why you don't go and check the manual PR.

Just because I missed it. You can make it more visible by leaving a comment here saying something like "replaced by XXX".
