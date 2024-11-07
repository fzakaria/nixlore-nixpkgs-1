From: "skykanin" <skykanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: foliate on darwin
Date: Thu, 07 Nov 2024 20:51:38 +0000
Message-ID: <302294.c2463187394@nixpkgs.nixlore.dev>
In-Reply-To: <302294@nixpkgs.nixlore.dev>
References: <302294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302294#issuecomment-2463187394
X-GitHub-Login: skykanin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Webkitgtk used to build on darwin, but doesn't anymore which is why it supports darwin, but it also marked as broken. See https://github.com/NixOS/nixpkgs/pull/145115

TL;DR: Fixing webkitgtk for darwin probably requires understanding of the code to fix the compilation issues
