From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add hmac-sha2-512 to default Macs for OpenSSH
Date: Tue, 06 Aug 2024 17:22:24 +0000
Message-ID: <330874.c2271779979@nixpkgs.nixlore.dev>
In-Reply-To: <330874@nixpkgs.nixlore.dev>
References: <330874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330874#issuecomment-2271779979
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was removed in https://github.com/NixOS/nixpkgs/pull/231165 because they are MAC-then-Encrypt algorithms.

Workaround appeared in the NixOS 23.05 release notes: https://github.com/NixOS/nixpkgs/pull/231165#issuecomment-1567409129

The mozilla team that did the public security work was layed off back in 2020, so that documentation is sadly outdated.
