From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca-slicer: fix gcc14
Date: Tue, 07 Jan 2025 09:52:28 +0000
Message-ID: <369729.c2574850374@nixpkgs.nixlore.dev>
In-Reply-To: <369729@nixpkgs.nixlore.dev>
References: <369729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369729#issuecomment-2574850374
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but in 24.11 when you running the software is crashing after 5-10sec (have remove my profile to test but is same)

Which exact version do you mean? The one built from this branch is unlikely to work on 24.05 to begin with due to the driver version mismatch.

You'd need to backport this patch to 24.11 and build orca-slicer with the versions of dependencies of that branch and run it in a 24.11 installation to have a chance to actually run this.

Just to confirm, does the version currently on 24.11 work when ran inside a 24.11 installation?
