From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aqbanking: 6.5.12beta -> 6.6.0; gwenhywfar: 5.11.2beta -> 5.12.0
Date: Sun, 13 Jul 2025 22:56:05 +0000
Message-ID: <373153.r3014383274@nixpkgs.nixlore.dev>
In-Reply-To: <373153@nixpkgs.nixlore.dev>
References: <373153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373153#pullrequestreview-3014383274
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, I was unable to find a change log or release notes for either of them.

Yeah, I guess it's probably expected to use Git as the changelog (GitHub URLs because upstream Redmine was timing out):

  * https://github.com/aqbanking/aqbanking/compare/6.5.12beta...6.6.0
  * https://github.com/aqbanking/gwenhywfar/compare/5.11.2beta...5.12.0

Btw. version [5.12.1](https://aquamaniac.de/rdm/attachments/533/gwenhywfar-5.12.1.tar.gz) of Gwenhywfar was released last week, so it might be a good idea to directly update to 5.12.1.
