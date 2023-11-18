From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 1.9.7 -> 1.9.9
Date: Sat, 18 Nov 2023 15:21:45 +0000
Message-ID: <268137.c1817536392@nixpkgs.nixlore.dev>
In-Reply-To: <268137@nixpkgs.nixlore.dev>
References: <268137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268137#issuecomment-1817536392
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: 

- efivar not used on Linux since 1.9.3: https://github.com/fwupd/fwupd/commit/16c83e6bca029cceba423111b8cf6ab2d49c3801
- dummy plugin always enabled: https://github.com/fwupd/fwupd/commit/61b51e2324156160907c8aefde8357beec253a1b
