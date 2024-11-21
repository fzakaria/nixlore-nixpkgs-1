From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/activation, switch-to-configuration-ng, doc: improve NIXOS_LUSTRATE installation experience
Date: Thu, 21 Nov 2024 15:03:31 +0000
Message-ID: <349049.c2491473137@nixpkgs.nixlore.dev>
In-Reply-To: <349049@nixpkgs.nixlore.dev>
References: <349049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349049#issuecomment-2491473137
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just finished helping another person debug a lustrate install, and discovered another pitfall: the systemd initrd doesn't support lustrating.

I should add a note about that in the manual in this PR.
