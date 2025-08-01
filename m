From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-export: init at 1.0.5
Date: Fri, 01 Aug 2025 23:59:31 +0000
Message-ID: <421159.r3080792547@nixpkgs.nixlore.dev>
In-Reply-To: <421159@nixpkgs.nixlore.dev>
References: <421159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421159#pullrequestreview-3080792547
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I tested locally on x86_64-linux, was able to authenticate and see my e-mails being written to $HOME/.config/protonmail-export/jon@jh86.org/mail_20250801_195652

I left a small nitpick (specify platforms) but functionally, the package seems to be working as expected.
