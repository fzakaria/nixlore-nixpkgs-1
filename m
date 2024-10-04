From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoom-us: fix web view and add pulseaudio dependency
Date: Fri, 04 Oct 2024 18:12:22 +0000
Message-ID: <344377.c2394313458@nixpkgs.nixlore.dev>
In-Reply-To: <344377@nixpkgs.nixlore.dev>
References: <344377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344377#issuecomment-2394313458
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@liff do you know what's the minimum version in which this patch works? I'm thinking of submitting a follow-up PR to add a version check before adding the `ZoomWebviewHost` fixups, as this breaks with version `6.0.2.4680`, and I'm unfortunately stuck on this version until Zoom makes this app usable again (affected by https://github.com/NixOS/nixpkgs/issues/322970).
