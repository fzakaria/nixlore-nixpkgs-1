From: "MDM23" <MDM23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] cargo-tauri.hook: init
Date: Tue, 03 Sep 2024 19:07:25 +0000
Message-ID: <335751.c2327228558@nixpkgs.nixlore.dev>
In-Reply-To: <335751@nixpkgs.nixlore.dev>
References: <335751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335751#issuecomment-2327228558
X-GitHub-Login: MDM23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently updating `surrealist` to the latest version, which requires cargo-tauri v2. Do you see any way to have v1 and v2 as top-level packages with the new hook?

Initially, I just overwrote it locally:

https://github.com/NixOS/nixpkgs/pull/335619/files#diff-7593db6b9b5b36a086f481cfdce0d8629e002817795794ab40592d321f2e93c2R27
