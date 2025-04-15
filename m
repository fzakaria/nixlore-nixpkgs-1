From: "jorikvanveen" <jorikvanveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] posting: 2.6.0 -> 2.7.0
Date: Tue, 15 Apr 2025 12:03:21 +0000
Message-ID: <395888.c2804816913@nixpkgs.nixlore.dev>
In-Reply-To: <395888@nixpkgs.nixlore.dev>
References: <395888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395888#issuecomment-2804816913
X-GitHub-Login: jorikvanveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

textual-autocomplete has been updated in master which should fix that issue. There is another crash which can be fixed by adding `tree-sitter-json` and `tree-sitter-html` to the dependencies. Is it possible for me to change this PR? Should I maybe open another one instead?
