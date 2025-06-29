From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redmine: Move optional gems to Gemfile.local
Date: Sun, 29 Jun 2025 06:44:16 +0000
Message-ID: <412665.c3016351661@nixpkgs.nixlore.dev>
In-Reply-To: <412665@nixpkgs.nixlore.dev>
References: <412665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412665#issuecomment-3016351661
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Deleting caches and restarting redmine didn't help. But then I tried to change the NixOS configuration and switch to it, than change and switch back and redmine started.

Update: The above is not true. I accidentally switched to older nixpkgs without this PR. After switching to the current nixpkgs, the problem still appears.
