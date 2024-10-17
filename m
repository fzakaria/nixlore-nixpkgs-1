From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: telegram-desktop
Date: Thu, 17 Oct 2024 15:02:57 +0000
Message-ID: <349273.c2419798435@nixpkgs.nixlore.dev>
In-Reply-To: <349273@nixpkgs.nixlore.dev>
References: <349273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349273#issuecomment-2419798435
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > fatal: unable to access 'https://github.com/telegramdesktop/tdesktop.git/': OpenSSL/3.3.2: error:80000002:system library::No such file or directory
> 
> Looks like Hydra failed to download the source.
> 
> In fact it builds fine on my machine.

then I need to report to hydra Github?
because I don't have binary cache for telegram-desktop because of that issue.
