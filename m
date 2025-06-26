From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linphone: Add LDAP support
Date: Thu, 26 Jun 2025 06:58:49 +0000
Message-ID: <418469.r2960908053@nixpkgs.nixlore.dev>
In-Reply-To: <418469@nixpkgs.nixlore.dev>
References: <418469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418469#pullrequestreview-2960908053
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The only concern I can express is that you build open-ldap with make, while BC builds it with CMake. So there's no guarantee that it'll keep building with make in the future (or not without further patching of the Makefile).

On the other hand, I understand that sticking to the derivation for upstream open-ldap should spare some headaches.

I guess a simple warning comment may help save time for the next person trying to figure this out.

Reviewed-by: ThibaultLemaire <ThibaultLemaire@users.noreply.github.com>
