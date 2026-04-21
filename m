From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] plover: unbork and move to by-name
Date: Tue, 21 Apr 2026 18:39:16 +0000
Message-ID: <419593.c4290954848@nixpkgs.nixlore.dev>
In-Reply-To: <419593@nixpkgs.nixlore.dev>
References: <419593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419593#issuecomment-4290954848
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well it looks like there's a merge conflict I need to fix now. Adding this back to my backlog.

It is caused by #483842 moving `pokefinder` to `pkgs/by-name` and dropping the all-packages.nix entry right next to the previous `plover` entry.

@Pandapip1 May I help resolve it?
