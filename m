From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dangerzone: init at 0.9.1
Date: Thu, 28 Aug 2025 23:32:03 +0000
Message-ID: <405920.c3235255808@nixpkgs.nixlore.dev>
In-Reply-To: <405920@nixpkgs.nixlore.dev>
References: <405920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405920#issuecomment-3235255808
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd rather not package `dangerzone` (alert: nominative determinism) if it means introducing this helper. 😬

My experience with undoing other derivations hand-rolled vendoring is: it's not as big a deal as you might think. Most of them don't change dependencies very often. Those that do? 🤨
