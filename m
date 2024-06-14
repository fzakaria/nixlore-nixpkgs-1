From: "nvmd" <nvmd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi-upnext: init at 1.1.9+matrix1
Date: Fri, 14 Jun 2024 22:44:14 +0000
Message-ID: <319239.c2168850266@nixpkgs.nixlore.dev>
In-Reply-To: <319239@nixpkgs.nixlore.dev>
References: <319239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319239#issuecomment-2168850266
X-GitHub-Login: nvmd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i think there is value in using the upstream curated addon as the PR currently stands i don't want to become an opinionated `kodi` source more than we need to be

Absolutely agree. I just think we had to consider other options (as long as it goes together with the intention of the PR author to add not a package, but some particular functionality it provides for him, and is, ideally, maintained by someone) because I guess we don't want to become a source of upstream, but nevertheless broken/unmaintained/outdated packages either 😀.
Which we did indeed consider, thanks @sanzoghenzo @aanderse
