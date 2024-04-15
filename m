From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/systemd-stage-1: Support resolved
Date: Mon, 15 Apr 2024 16:51:46 +0000
Message-ID: <304322.c2057373116@nixpkgs.nixlore.dev>
In-Reply-To: <304322@nixpkgs.nixlore.dev>
References: <304322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304322#issuecomment-2057373116
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still needs a NixOS test. Help would be greatly appreciated on this, because I'm not actually all that familiar with how to deal with DNS and have already spent hours trying to write a test that I'm pretty sure is nowhere near correct. First, the test should make sure that stage 2 resolved works since AFAICT we don't have a test for that yet, and then we can extend to it to make sure stage 1 works as well.
