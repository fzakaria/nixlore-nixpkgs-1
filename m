From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] akkoma: Backport #300343 to release 23.11
Date: Sat, 13 Apr 2024 08:15:58 +0000
Message-ID: <303733.c2053568828@nixpkgs.nixlore.dev>
In-Reply-To: <303733@nixpkgs.nixlore.dev>
References: <303733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303733#issuecomment-2053568828
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed a number of non‐functional changes to formatting inconsistent with the rest of the files, for example: <https://github.com/NixOS/nixpkgs/pull/303733/files#diff-9a3a1a75457221f8bb90ae13db288c63d6b452bb58e332abc52203504372f70dL112> or <https://github.com/NixOS/nixpkgs/pull/303733/files#diff-9a3a1a75457221f8bb90ae13db288c63d6b452bb58e332abc52203504372f70dL73>. It does not matter to me personally, but I suspect that these may have been introduced unintentionally.

I ran the tests locally and was unable to reproduce the issue with the confined test we experienced on master. The module tests both pass consistently.

I wondered if it makes sense to mention this update in the 23.11 release notes with respect to the security implications of serving media from the same domain. I don’t think it is strictly necessary as this update does not break anything, and I do not have a strong opinion on it.

Thank you for taking care of this update, @tcmal.
