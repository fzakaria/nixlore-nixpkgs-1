From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coc-diagnostic: migrate from nodePackages
Date: Sun, 30 Jun 2024 15:20:09 +0000
Message-ID: <323500.c2198595950@nixpkgs.nixlore.dev>
In-Reply-To: <323500@nixpkgs.nixlore.dev>
References: <323500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323500#issuecomment-2198595950
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Why is this not working?
2. A better name for this would be
```
<package>: migrate out of nodePackages
```
"Remove" communicates the idea it is being deleted without replacement.

3. You commented this migration out of `nodePackages` is part of a cleanup task. It would be interesting to reference it on the PR message.
