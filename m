From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pulumiPackages: move implementation to pkgs/by-name
Date: Wed, 26 Mar 2025 22:03:31 +0000
Message-ID: <386789.c2755843404@nixpkgs.nixlore.dev>
In-Reply-To: <386789@nixpkgs.nixlore.dev>
References: <386789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386789#issuecomment-2755843404
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am running the snippet from the description on x86_64-linux and I get this:

Bug in Pulumi Python package, see https://github.com/pulumi/pulumi/issues/18965. I’ll be adding an update script in the next PR along with a version bump to fix this.
