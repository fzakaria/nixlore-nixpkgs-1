From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/chromium: simple option to install chromium system-wide
Date: Mon, 14 Apr 2025 19:31:42 +0000
Message-ID: <394028.r2765466172@nixpkgs.nixlore.dev>
In-Reply-To: <394028@nixpkgs.nixlore.dev>
References: <394028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394028#pullrequestreview-2765466172
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Blocking as maintainer. This doesn't properly address the issues previously brought up in https://github.com/NixOS/nixpkgs/pull/334726.

Specifically, with this change it is no longer possible to use policies without specifying a package and having it added to the system closure.

Moreover, the policies that users currently set using `extraOpts` will be discarded by this change and they will not get warned that `package` needs to be set.
