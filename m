From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gambit-project: init at 16.1.1
Date: Mon, 22 Jan 2024 19:16:56 +0000
Message-ID: <282756.c1904647330@nixpkgs.nixlore.dev>
In-Reply-To: <282756@nixpkgs.nixlore.dev>
References: <282756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282756#issuecomment-1904647330
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually `strictDeps = true;` broke `wx-config` detection, I'll revert it
