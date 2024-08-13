From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot-builder: fix specialisations with special characters
Date: Tue, 13 Aug 2024 20:39:30 +0000
Message-ID: <333857.c2287098961@nixpkgs.nixlore.dev>
In-Reply-To: <333857@nixpkgs.nixlore.dev>
References: <333857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333857#issuecomment-2287098961
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made #334473 to address the boot counting compatibility, revert the faulty mitigation, and add a test. Sorry to take over like that!
