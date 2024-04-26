From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove all empty lambda formals
Date: Fri, 26 Apr 2024 11:39:39 +0000
Message-ID: <306955.r2024843664@nixpkgs.nixlore.dev>
In-Reply-To: <306955@nixpkgs.nixlore.dev>
References: <306955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306955#pullrequestreview-2024843664
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The tooling is good, but:
1) We should definitely not remove EVERY trailing comma, especially in multiline expressions
2) I'm pretty sure the rest of this will be covered by the eventual nixfmt implementation (ping @piegamesde for that)
