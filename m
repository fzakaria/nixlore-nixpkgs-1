From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mpvScripts: make into a scope
Date: Wed, 27 Dec 2023 22:32:30 +0000
Message-ID: <273158.c1870667566@nixpkgs.nixlore.dev>
In-Reply-To: <273158@nixpkgs.nixlore.dev>
References: <273158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273158#issuecomment-1870667566
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Marking as draft: conversion to scope breaks `drv.overrideAttrs` somehow~~
Nevermind, found a workaround: `mapAttrs addTests (lib.makeScope ...)` works, even though the reverse does not
