From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.gitea: add extraRootConfig
Date: Mon, 25 Dec 2023 10:38:01 +0000
Message-ID: <276615.r1795843076@nixpkgs.nixlore.dev>
In-Reply-To: <276615@nixpkgs.nixlore.dev>
References: <276615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276615#pullrequestreview-1795843076
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

:-1: 

`extraConfig` is already deprecated for the downsides outlined in RFC42, so I'm against adding another option that makes use of this anti-pattern.

Instead, everything should be done via settings, i.e. settings should be altered to also allow flat key/value associations (i.e. `settings.RUN_USER = cfg.user;` and then the entire file can be generated from settings)[1].

[1] Assuming I understand what you're trying to achieve, I asked a question in the issue you filed before.
