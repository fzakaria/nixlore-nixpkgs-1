From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabby-terminal-bin: init at 1.0.223
Date: Mon, 19 May 2025 15:00:23 +0000
Message-ID: <408724.c2891357306@nixpkgs.nixlore.dev>
In-Reply-To: <408724@nixpkgs.nixlore.dev>
References: <408724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408724#issuecomment-2891357306
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO the from-source PR is looking just fine. After some refactorings, maintaining will be simple enough. I would help maintain it if needed. Keep in mind these `electron` apps look bad all the time in nixpkgs, for example [logseq](https://github.com/NixOS/nixpkgs/blob/9f727c812451afd6c462dbe95002344965704faa/pkgs/by-name/lo/logseq/package.nix) (no hate TomaSajt you are a very skilled maintainer)
