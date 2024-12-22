From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] mautrix-whatsapp: 0.11.1 -> 0.11.2
Date: Sun, 22 Dec 2024 13:44:24 +0000
Message-ID: <367164.c2558461744@nixpkgs.nixlore.dev>
In-Reply-To: <367164@nixpkgs.nixlore.dev>
References: <367164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367164#issuecomment-2558461744
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Everything marked as broken? 😕

Olm is marked as insecure and this explicitly depends on olm, so yeah if you want to use it, you have to allow-list it explicitly.
