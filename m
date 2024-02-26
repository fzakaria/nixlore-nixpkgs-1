From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpsoffice{-cn}: 11.1.0.11711 -> 11.1.0.11719
Date: Mon, 26 Feb 2024 01:58:02 +0000
Message-ID: <291081.c1963189030@nixpkgs.nixlore.dev>
In-Reply-To: <291081@nixpkgs.nixlore.dev>
References: <291081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291081#issuecomment-1963189030
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI, there seems to be some missing patching

This is expected，qt4 has removed https://github.com/NixOS/nixpkgs/pull/174634

libkappessframework.so does not have any packages provided. It should be a legacy issue from upstream(wps) and does not affect core functions.
