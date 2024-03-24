From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib60870: init at 2.3.2
Date: Sun, 24 Mar 2024 11:36:14 +0000
Message-ID: <298583.r1956529589@nixpkgs.nixlore.dev>
In-Reply-To: <298583@nixpkgs.nixlore.dev>
References: <298583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298583#pullrequestreview-1956529589
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Use finalAttrs to set rev to current version, and maybe also add a update script:

```nix
  passthru.updateScript = gitUpdater {
    rev-prefix = "v";
  };
```
