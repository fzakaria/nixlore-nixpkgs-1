From: "srounce" <srounce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerouting: init at 2.1.0
Date: Sun, 20 Apr 2025 21:40:01 +0000
Message-ID: <371943.c2817350622@nixpkgs.nixlore.dev>
In-Reply-To: <371943@nixpkgs.nixlore.dev>
References: <371943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371943#issuecomment-2817350622
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my config I have `nix.settings.sandbox = true` and it builds fine for me. I purged my store of all freerouting related paths and rebuilt and don't get hit this issue.
