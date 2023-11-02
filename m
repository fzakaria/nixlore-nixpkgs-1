From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add bashtop v0.9.25
Date: Thu, 02 Nov 2023 02:56:19 +0000
Message-ID: <264894.c1789983672@nixpkgs.nixlore.dev>
In-Reply-To: <264894@nixpkgs.nixlore.dev>
References: <264894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264894#issuecomment-1789983672
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> oh i just looked at the source repo... bashtop hasn't had any commits in 2 years and has been replaced with btop.

This. I don't see the point in adding bashtop which is unmaintained and replaced by btop. bpytop was removed for this exact reason : https://github.com/NixOS/nixpkgs/pull/216878
