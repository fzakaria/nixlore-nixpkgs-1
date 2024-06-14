From: "ilya-epifanov" <ilya-epifanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inav-configurator: 5.1.0 -> 7.1.1, 6.1.0, versioned packaging
Date: Fri, 14 Jun 2024 21:46:50 +0000
Message-ID: <310815.c2168804250@nixpkgs.nixlore.dev>
In-Reply-To: <310815@nixpkgs.nixlore.dev>
References: <310815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310815#issuecomment-2168804250
X-GitHub-Login: ilya-epifanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rationale behind versioned packaging is very simple. INAV configurator 5.x only supports INAV 5.x, 6.x only supports INAV 6.x and so on. If the firmware flies well, there's no need to upgrade.

Regarding splitting it into separate PRs, I propose splitting it like this:
* inav-configurator: support versioned packaging
* inav-configurator: rename to inav-configurator5
* inav-configurator6: init at 6.1.0
* inav-configurator7: init at 7.1.1

@MikaelFangel @marcusramberg @Rose-David what do you think?
