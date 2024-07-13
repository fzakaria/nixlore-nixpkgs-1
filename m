From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-macos: init at 10.15.2-265540
Date: Sat, 13 Jul 2024 13:30:56 +0000
Message-ID: <326770.c2226904055@nixpkgs.nixlore.dev>
In-Reply-To: <326770@nixpkgs.nixlore.dev>
References: <326770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326770#issuecomment-2226904055
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Telegram uses [entitlements][1]. Removing the signature and replacing it with an ad hoc one will presumably disable the application sandbox and prevent use of entitlements. Is there another way to disable automatic updates?

[1]: https://github.com/search?q=repo%3Aovertake%2FTelegramSwift%20entitlement&type=code
