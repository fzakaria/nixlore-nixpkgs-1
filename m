From: "lopter" <lopter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/syncthing: define and handle encryptionPassword option
Date: Sat, 05 Apr 2025 03:02:53 +0000
Message-ID: <383442.c2780162896@nixpkgs.nixlore.dev>
In-Reply-To: <383442@nixpkgs.nixlore.dev>
References: <383442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383442#issuecomment-2780162896
X-GitHub-Login: lopter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I have unrelated but conflicting changes, and I'll take a look later. My changes are:

- [syncthing: do not override existing devices or folders unless asked](https://github.com/NixOS/nixpkgs/commit/b4f2d69e4871d80fd11fe6fab0ed86bee7541aa5);
- [nixos/syncthing: add an option to set the API Key using a file](https://github.com/NixOS/nixpkgs/commit/f78dd6a4709d276c3822dde2a28ff9e9a2c20ba9).

I can rebase over this (prior) work.
