From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spider: init at 2.33.11
Date: Tue, 18 Mar 2025 14:54:20 +0000
Message-ID: <389848.c2733554583@nixpkgs.nixlore.dev>
In-Reply-To: <389848@nixpkgs.nixlore.dev>
References: <389848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389848#issuecomment-2733554583
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add your user to `trusted-users` in nix.conf. For example, mine is:
```
trusted-users = root ece @wheel @admin
```
The @ means a group.
