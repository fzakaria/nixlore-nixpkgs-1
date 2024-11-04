From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ant: 1.10.11 -> 1.10.15, add update script
Date: Mon, 04 Nov 2024 17:43:45 +0000
Message-ID: <353301.c2455333829@nixpkgs.nixlore.dev>
In-Reply-To: <353301@nixpkgs.nixlore.dev>
References: <353301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353301#issuecomment-2455333829
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Beware, you're rebuilding LibreOffice several times (due to the `ant <- rhino <- libreoffice-*fresh*` dependency chain).
