From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: telegram-desktop
Date: Thu, 17 Oct 2024 13:40:32 +0000
Message-ID: <349273.c2419581627@nixpkgs.nixlore.dev>
In-Reply-To: <349273@nixpkgs.nixlore.dev>
References: <349273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349273#issuecomment-2419581627
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fatal: unable to access 'https://github.com/telegramdesktop/tdesktop.git/': OpenSSL/3.3.2: error:80000002:system library::No such file or directory

Looks like Hydra failed to download the source.

In fact it builds fine on my machine.
