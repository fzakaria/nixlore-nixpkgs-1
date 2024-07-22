From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yt-dlp: move to by-name, add curl impersonation support
Date: Mon, 22 Jul 2024 15:38:41 +0000
Message-ID: <329015.c2243261709@nixpkgs.nixlore.dev>
In-Reply-To: <329015@nixpkgs.nixlore.dev>
References: <329015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329015#issuecomment-2243261709
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This will produce runtime failures

Works fine with the targets that are common to both repos, e.g.
```
result/bin/yt-dlp --impersonate 'Chrome-100' <url>
```
Though sure, `curl-impersonate` should eventually be updated.
