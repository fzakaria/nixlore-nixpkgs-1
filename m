From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] input-leap: build on Darwin at 3.0.3
Date: Mon, 30 Jun 2025 00:52:36 +0000
Message-ID: <420038.c3017382987@nixpkgs.nixlore.dev>
In-Reply-To: <420038@nixpkgs.nixlore.dev>
References: <420038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420038#issuecomment-3017382987
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I tried it again and AFAICT it works fine. I ran a Linux peer (with Deskflow actually) and it connects and works fine with Darwin Input Leap as the server.

I don't really see a way to verify that it is using OpenSSL specifically. But I see the lock icons on both sides and the SSL fingerprint (the SHA256 one) matches.
