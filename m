From: "highjeans" <highjeans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inngest: init at 1.11.13
Date: Tue, 10 Jun 2025 07:59:20 +0000
Message-ID: <414522.c2958057898@nixpkgs.nixlore.dev>
In-Reply-To: <414522@nixpkgs.nixlore.dev>
References: <414522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414522#issuecomment-2958057898
X-GitHub-Login: highjeans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the update script fails because `jq` manages to get an EOF when parsing `package.json` in the patch phase, but adding something like `cat package.json` or `ls` before the `jq` command makes it work for some reason.
