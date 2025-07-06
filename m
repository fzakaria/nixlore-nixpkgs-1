From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: add `nextcloud.nginx.enableFastcgiRequestBuffering` option
Date: Sun, 06 Jul 2025 11:44:34 +0000
Message-ID: <419120.c3041352521@nixpkgs.nixlore.dev>
In-Reply-To: <419120@nixpkgs.nixlore.dev>
References: <419120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419120#issuecomment-3041352521
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point.

@jfly maybe add a small paragraph in the `Common problems` section of `nextcloud.md`? Ideally something that briefly describes the issue and links to the option's description (details such as potential timeouts don't need to be repeated since we already have that in the description of the option we added).

The latter is pretty descriptive already, but I think it's easier to discover the section in the manual than encountering the option when searching for a solution.

If you don't have the capacity for this, I may do it later today/tomorrow.
