From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfn-electron: init at 2.1.2
Date: Sun, 10 Nov 2024 10:18:09 +0000
Message-ID: <353887.r2425711611@nixpkgs.nixlore.dev>
In-Reply-To: <353887@nixpkgs.nixlore.dev>
References: <353887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353887#pullrequestreview-2425711611
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many electron apps in Nixpkgs don't ship their own version of Electron. Perhaps we can do the same here (i.e. the wrapper should run `${lib.getExe electron}` with the .asar as the argument
