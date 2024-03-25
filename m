From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epub-thumbnailer: init at unstable-2024-03-16
Date: Mon, 25 Mar 2024 08:16:32 +0000
Message-ID: <298771.r1957052697@nixpkgs.nixlore.dev>
In-Reply-To: <298771@nixpkgs.nixlore.dev>
References: <298771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298771#pullrequestreview-1957052697
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks good, just some small nitpicks.

Maybe also add an update script

```nix
  passthru.updateScript = unstableGitUpdater { };
```
