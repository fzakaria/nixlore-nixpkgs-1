From: "elfenermarcell" <elfenermarcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ladybird: Fails to launch on x86_64-linux
Date: Mon, 03 Mar 2025 17:17:08 +0000
Message-ID: <386413.c2695059623@nixpkgs.nixlore.dev>
In-Reply-To: <386413@nixpkgs.nixlore.dev>
References: <386413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386413#issuecomment-2695059623
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

    XDG_DATA_DIRS="$XDG_DATA_DIRS:""`fc-list | cut -d: -f1 | xargs dirname | sort | uniq | sed 's/fonts\/.*$//' | paste -sd:`" Ladybird
I wrote this (somewhat terrifying) pipeline that allows ladybird to access fontconfig fonts without enabling fontdir.
