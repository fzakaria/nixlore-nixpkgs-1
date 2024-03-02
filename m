From: "padhia" <padhia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Sat, 02 Mar 2024 13:56:19 +0000
Message-ID: <286522.c1974802987@nixpkgs.nixlore.dev>
In-Reply-To: <286522@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#issuecomment-1974802987
X-GitHub-Login: padhia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, a different parent could explain why the environment variable isn't available.

I set it that way because I wanted that environment variable set only if I am running, say a local Konsole session, that is part of the GUI session, but do not want that variable set when I ssh remotely.
