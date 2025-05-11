From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disko: 1.11.0 -> 1.12.0
Date: Sun, 11 May 2025 10:04:56 +0000
Message-ID: <405812.c2869666765@nixpkgs.nixlore.dev>
In-Reply-To: <405812@nixpkgs.nixlore.dev>
References: <405812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405812#issuecomment-2869666765
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SC2034 is disabled in disko because we set variables that are used by hooks and therefore not visible to shellcheck.
