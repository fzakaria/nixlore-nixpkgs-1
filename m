From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_18: drop due to upstream EOL
Date: Fri, 18 Apr 2025 13:38:19 +0000
Message-ID: <399426.c2815467752@nixpkgs.nixlore.dev>
In-Reply-To: <399426@nixpkgs.nixlore.dev>
References: <399426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399426#issuecomment-2815467752
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened https://github.com/NixOS/nixpkgs/pull/399749 to land the changes to packages except the 6 that this PR breaks.

Not sure how to deal with the broken ones, if they can't be fixed before the release freeze, should we mark them as broken or give up on this PR?
