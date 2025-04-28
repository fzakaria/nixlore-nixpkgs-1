From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ferdium: Autostarts even though not part of active system generation
Date: Mon, 28 Apr 2025 13:21:00 +0000
Message-ID: <402309.c2835227737@nixpkgs.nixlore.dev>
In-Reply-To: <402309@nixpkgs.nixlore.dev>
References: <402309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402309#issuecomment-2835227737
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we can refer to NixOS specific paths here. This would break in Home-Manager/other Linux. I think declaratively managing autostart is out of scope of the package. This could be a nixos/Home-Manager module instead. That module likely would not touch desktop files that have been added by users manually.
