From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Mon, 02 Jun 2025 12:06:19 +0000
Message-ID: <379731.r2887985537@nixpkgs.nixlore.dev>
In-Reply-To: <379731@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#pullrequestreview-2887985537
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM other than maybe switching the warning to an assertion.

Note, I included a few comments below that aren't intended as discussion/suggestions **not** as feedback asking for changes. You can mark these as resolved and/or discuss further.

The only thing I think is worth discussing as a potential blocker is whether the new warning should instead be an assertion: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2120943203
