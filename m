From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuget-to-nix: Don't compress connection to index
Date: Mon, 13 May 2024 01:32:54 +0000
Message-ID: <309413.c2106475006@nixpkgs.nixlore.dev>
In-Reply-To: <309413@nixpkgs.nixlore.dev>
References: <309413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309413#issuecomment-2106475006
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like nuget API server no longer returns brotli, so this is unnecessary
