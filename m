From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.types.attrNamesToTrue: add
Date: Mon, 19 May 2025 07:55:10 +0000
Message-ID: <407575.c2889997960@nixpkgs.nixlore.dev>
In-Reply-To: <407575@nixpkgs.nixlore.dev>
References: <407575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407575#issuecomment-2889997960
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is a fair point. We could perhaps frame them for the purpose of migrations only?
It does go against the principle of least surprise.

When reading a definition like `plugins = [ "foo" "bar" "hats" ];`, I would not expect to be able to say `plugins.hats.package` and `plugins.hats.classyOnly`, and a novice would have no idea how to do that in their `configuration.nix` "flat" configuration file.
