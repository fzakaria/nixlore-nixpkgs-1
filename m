From: "AlephNought0" <AlephNought0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gamescope 3.14.23 broken
Date: Sat, 13 Jul 2024 13:40:25 +0000
Message-ID: <326591.c2226906468@nixpkgs.nixlore.dev>
In-Reply-To: <326591@nixpkgs.nixlore.dev>
References: <326591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326591#issuecomment-2226906468
X-GitHub-Login: AlephNought0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that adding the package through the gamescope module makes gamescope not work. Adding it through other means such as ``environment.systemPackages`` does work.
