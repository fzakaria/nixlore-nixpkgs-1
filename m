From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: add guiPasswordFile option
Date: Thu, 06 Feb 2025 09:07:58 +0000
Message-ID: <290485.r2598013245@nixpkgs.nixlore.dev>
In-Reply-To: <290485@nixpkgs.nixlore.dev>
References: <290485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290485#pullrequestreview-2598013245
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couple nitpicks about comments, and I would want to see the password file updating be moved to before syncthing gets restarted, but that's not critical I don't think.

I would very much like to see this merged, I've been running this updated module on my server for a few weeks now and I haven't been having any hiccups so far. The diff LGTM, but disclaimer that I am not a syncthing maintainer nor a security expert.
