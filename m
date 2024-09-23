From: "Stekke" <Stekke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] brlaser: switch to more-maintained upstream, same as Fedora
Date: Mon, 23 Sep 2024 09:31:12 +0000
Message-ID: <342800.c2367680668@nixpkgs.nixlore.dev>
In-Reply-To: <342800@nixpkgs.nixlore.dev>
References: <342800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342800#issuecomment-2367680668
X-GitHub-Login: Stekke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually @ahydronous would you like to take over maintenance of this package from me? I don't have a brother laser printer anymore either.  
The way to do this is to add yourself to the `maintainers/maintainer-list.nix` file, and then change the `maintainers = with maintainers; [ ... ];` line
