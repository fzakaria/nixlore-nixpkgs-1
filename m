From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-lib: fix building of empty unit files
Date: Thu, 02 Nov 2023 05:24:58 +0000
Message-ID: <264811.r1709476923@nixpkgs.nixlore.dev>
In-Reply-To: <264811@nixpkgs.nixlore.dev>
References: <264811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264811#pullrequestreview-1709476923
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Makes me wonder if `unit.text` should simply not allowed to be null and forced to be an empty string in such cases. But I don't think this matters.

Reviewed-by: ElvishJerricco <ElvishJerricco@users.noreply.github.com>
