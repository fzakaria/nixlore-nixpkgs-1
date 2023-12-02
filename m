From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreshRSS : Unable to add extensions
Date: Sat, 02 Dec 2023 21:26:22 +0000
Message-ID: <271721.c1837257493@nixpkgs.nixlore.dev>
In-Reply-To: <271721@nixpkgs.nixlore.dev>
References: <271721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271721#issuecomment-1837257493
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/var/lib/freshrss` is the "data"-directory, so the extensions are not read. That is intentional.

The rest is located in the package. So we have to package the extensions as well and add them to the package.
