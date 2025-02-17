From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lerna: repackage with buildNpmPackage
Date: Mon, 17 Feb 2025 22:20:53 +0000
Message-ID: <381617.c2664160116@nixpkgs.nixlore.dev>
In-Reply-To: <381617@nixpkgs.nixlore.dev>
References: <381617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381617#issuecomment-2664160116
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am just going to assume that this is a general thing and we merge this for now :)

> Hmm I am wondering now though, would it be considered bad practice if I changed this to point to a personal fork of `lerna` that actually provides a proper lockfile for both versions, so we don't have to keep the lockfile in the `nixpkgs` VCS?

That makes it harder for everyone to update.
