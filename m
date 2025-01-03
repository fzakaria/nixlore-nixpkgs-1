From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] libajantv2: 16.2-bugfix5 -> 17.1.0
Date: Fri, 03 Jan 2025 11:27:10 +0000
Message-ID: <367135.c2569079338@nixpkgs.nixlore.dev>
In-Reply-To: <367135@nixpkgs.nixlore.dev>
References: <367135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367135#issuecomment-2569079338
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regressed gst-plugins-bad on musl. Fix is https://github.com/NixOS/nixpkgs/pull/370562.
