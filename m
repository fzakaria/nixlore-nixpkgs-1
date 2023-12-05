From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keyboard issues since upgrading to 23.11
Date: Tue, 05 Dec 2023 08:13:26 +0000
Message-ID: <271866.c1840225081@nixpkgs.nixlore.dev>
In-Reply-To: <271866@nixpkgs.nixlore.dev>
References: <271866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271866#issuecomment-1840225081
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be related to https://github.com/NixOS/nixpkgs/pull/259891 and https://github.com/NixOS/nixpkgs/pull/264787, I'll try to investigate.

Could you check if using `services.xserver.xkb.extraLayouts` instead works?
