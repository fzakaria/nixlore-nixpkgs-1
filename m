From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thunderbird-bin: add 137.0.2 as thunderbird-latest-bin
Date: Sun, 16 Mar 2025 12:29:07 +0000
Message-ID: <390091.c2727369781@nixpkgs.nixlore.dev>
In-Reply-To: <390091@nixpkgs.nixlore.dev>
References: <390091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390091#issuecomment-2727369781
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron

This PR adds a non-ESR (Extended Support Release) version of the binary package of Thunderbird.

Currently, we only have the ESR version, which is named `pkgs.thunderbird-bin-unwrapped`. This PR replaces it with two distinct versions:

1. `pkgs.thunderbird-latest-bin-unwrapped` - The standard release version
2. `pkgs.thunderbird-esr-bin-unwrapped` - The Extended Support Release version
