From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] stdenv and base packages: fix with __structuredAttrs enabled
Date: Mon, 30 Oct 2023 16:55:08 +0000
Message-ID: <263773.c1785658591@nixpkgs.nixlore.dev>
In-Reply-To: <263773@nixpkgs.nixlore.dev>
References: <263773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263773#issuecomment-1785658591
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found an issue with `pytestFlagsArray` which has been used different than all other `*Array` variables, which makes backward-compatibility difficult to achieve, might be a better option to break this option and fix it properly right away.
