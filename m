From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-beta-bin, firefox-devedition-bin: remove
Date: Mon, 09 Jun 2025 11:11:18 +0000
Message-ID: <414510.c2955479333@nixpkgs.nixlore.dev>
In-Reply-To: <414510@nixpkgs.nixlore.dev>
References: <414510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414510#issuecomment-2955479333
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One option is to make the -bin versions an alias for the source version, if those will be maintained going forward.

- Changed `firefox-beta-bin` and `firefox-devedition-bin` to aliases to `firefox-beta` and `firefox-devedition` with warning message.
- Removed the entry from rl-2511.section.md
