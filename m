From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot: remove hard coding path to module dir
Date: Mon, 10 Mar 2025 18:43:40 +0000
Message-ID: <387642.c2711509414@nixpkgs.nixlore.dev>
In-Reply-To: <387642@nixpkgs.nixlore.dev>
References: <387642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387642#issuecomment-2711509414
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be best to keep the current variant.
The `$out/lib/dovecot` directory contains the main dovecot libraries.
I wrote a letter to the dovecot developers, maybe it will be possible to solve the issue with loading additional modules through the configuration file.
