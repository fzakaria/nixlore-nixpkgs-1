From: "sagikazarmark" <sagikazarmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing connectors in benthos 4.40.0
Date: Wed, 20 Nov 2024 16:41:04 +0000
Message-ID: <357473.c2489077395@nixpkgs.nixlore.dev>
In-Reply-To: <357473@nixpkgs.nixlore.dev>
References: <357473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357473#issuecomment-2489077395
X-GitHub-Login: sagikazarmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect it's because they've been removed from the core and moved to Redpanda.

Not sure what's the right solution here to be honest.

The way Redpanda took over Benthos was controversial and there are still unanswered questions: https://github.com/redpanda-data/benthos/issues/8

Given Redpanda Connect is open source, I think the best path forward is adding that to nixpgs as well: https://github.com/redpanda-data/connect
