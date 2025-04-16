From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ferrishot: init at 0.1.0
Date: Wed, 16 Apr 2025 16:18:20 +0000
Message-ID: <399006.c2810082748@nixpkgs.nixlore.dev>
In-Reply-To: <399006@nixpkgs.nixlore.dev>
References: <399006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399006#issuecomment-2810082748
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fails to build on darwin:

`writableTmpDirAsHomeHook` did the trick X)
