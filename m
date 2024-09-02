From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] weblate: address additional review on package and dependencies
Date: Mon, 02 Sep 2024 09:58:16 +0000
Message-ID: <338217.rc1740646403@nixpkgs.nixlore.dev>
In-Reply-To: <338217.rc1739680281@nixpkgs.nixlore.dev>
References: <338217@nixpkgs.nixlore.dev> <338217.rc1739680281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338217#discussion_r1740646403
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/translation-finder/default.nix b/pkgs/development/python-modules/translation-finder/default.nix

Looks like cc0 is only used for Markdown files in the repository or CI config, as in files that don't change the behaviour of the software. Do we really need to set this as the license of the package? From my understanding we don't set the licenses of the source repository but the licenses of the code that constitutes the software.
