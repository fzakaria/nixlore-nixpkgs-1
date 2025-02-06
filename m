From: "MROvaiz" <MROvaiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-webui: python3.12-torch is marked as broken, refusing to evaluate.
Date: Thu, 06 Feb 2025 13:26:04 +0000
Message-ID: <379354.c2639826897@nixpkgs.nixlore.dev>
In-Reply-To: <379354@nixpkgs.nixlore.dev>
References: <379354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379354#issuecomment-2639826897
X-GitHub-Login: MROvaiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes,
if i comment `nixpkgs.config.rocmSupport = true;` then it was able to rebuild.
and it's working completely fine.

@raj-magesh , Please do let me know the exact use of `nixpkgs.config.rocmSupport = true;`.
I do have i5 13600k, RX 7800XT with 32GB RAM.

is that required config?

if its related to that PR, its been going on for long time.
