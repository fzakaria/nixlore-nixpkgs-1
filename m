From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telegram-desktop: package renamed on Linux
Date: Fri, 20 Jun 2025 02:16:02 +0000
Message-ID: <417883.c2989610694@nixpkgs.nixlore.dev>
In-Reply-To: <417883@nixpkgs.nixlore.dev>
References: <417883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417883#issuecomment-2989610694
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fron what i understand, the binary was renamed upstream, probably for consistency sake. On all other platforms excluding Linux the bin was already named "Telegram". We even had to have a switch statement for Linux and Mac before.
