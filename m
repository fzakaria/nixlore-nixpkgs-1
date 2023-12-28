From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] dart: Use Nix instead of Pub
Date: Thu, 28 Dec 2023 22:01:59 +0000
Message-ID: <263345.r1798439767@nixpkgs.nixlore.dev>
In-Reply-To: <263345@nixpkgs.nixlore.dev>
References: <263345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263345#pullrequestreview-1798439767
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> pub2nix still requires git hashes. But currently we have to specify a separate hash for every git dependency. Maybe it'd be better to have a single fixed-output derivation to get all the git dependencies and thus use only a single hash?

I think this would be a bit complicated to do. Probably better to keep it to a future PR if necessary. Also if we make an update script for buildDartApplication and buildFlutterApplication it wouldn't really matter.

> Maybe add instructions to convert the pubspec.lock to json? Not sure when Nix would say that, though. And it's quite simple to do anyway.

I still think this is necessary, but better to keep it to a different PR.

Reviewed-by: FlafyDev <FlafyDev@users.noreply.github.com>
