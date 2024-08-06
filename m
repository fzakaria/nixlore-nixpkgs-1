From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-pr: init at 0.0.2
Date: Tue, 06 Aug 2024 09:39:16 +0000
Message-ID: <330063.r2220803189@nixpkgs.nixlore.dev>
In-Reply-To: <330063@nixpkgs.nixlore.dev>
References: <330063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330063#pullrequestreview-2220803189
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also it expects an `example.toml` by default (which changed to `git-pr.toml` in the main branch), maybe we should substitute it to an absolute path (such as `$out/etc/example.toml`). It's used here https://github.com/picosh/git-pr/blob/v0.0.2/cmd/ssh/main.go#L12
