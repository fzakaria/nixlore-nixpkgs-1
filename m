From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow pre-/post-releases in pythonRuntimeDepsCheckHook
Date: Fri, 05 Apr 2024 07:48:37 +0000
Message-ID: <301698.c2039172116@nixpkgs.nixlore.dev>
In-Reply-To: <301698@nixpkgs.nixlore.dev>
References: <301698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301698#issuecomment-2039172116
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure this behavior is in place, so that pre-releases need an explicit opt in, and won't be automatically selected as the latest and greatest version. Many packages in fact don't want to upgrade to pre-release versions.

Packages that do can usually opt in by specifying the pre-release version in the requirement specifier. That should make the comparison work.
