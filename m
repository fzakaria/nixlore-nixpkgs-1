From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass-jsonapi: 1.15.13 -> 1.15.14
Date: Tue, 01 Oct 2024 07:49:52 +0000
Message-ID: <332367.c2385040897@nixpkgs.nixlore.dev>
In-Reply-To: <332367@nixpkgs.nixlore.dev>
References: <332367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332367#issuecomment-2385040897
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's peculiar that the repology information mentioned v1.15.14, as it was released only a few hours ago. I've been waiting upstream for months to release that, and I used GitHub's releases notifications. Anyway, here is the PR that fixes the src's hash: https://github.com/NixOS/nixpkgs/pull/345663 (From some reason the `goModules` hash was OK).
