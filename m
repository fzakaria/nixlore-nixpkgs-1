From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.switchboard-plug-about: Backport AppStream 1.0 build fix
Date: Sun, 10 Dec 2023 03:36:26 +0000
Message-ID: <272049.c1848847290@nixpkgs.nixlore.dev>
In-Reply-To: <272049@nixpkgs.nixlore.dev>
References: <272049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272049#issuecomment-1848847290
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a look at the `appstreamcli validate` thing, actually I will prefer fetchpatch https://github.com/ximion/appstream/commit/0e12d9840bef383c55b439d350649d95d8ef88f1. It makes no sense to make `developer-name-tag-deprecated` fail the build when `developer` is an unknown tag in appstream 0.15.x which is still shipped in e.g. ubuntu 22.04.
