From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ja2-stracciatella: refactor
Date: Fri, 31 Jan 2025 14:20:23 +0000
Message-ID: <353027.c2627469075@nixpkgs.nixlore.dev>
In-Reply-To: <353027@nixpkgs.nixlore.dev>
References: <353027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353027#issuecomment-2627469075
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well that sort of demonstrates the problem — I don't know why they're being removed.  In one comment on this PR you said they should be no-ops, but I don't know why.  So I can put that in the commit message and it's at least then somewhat more obvious looking back why they were removed, but it's not as good as if this was explained by the actual author who will always know best the actual motivation behind the change.
