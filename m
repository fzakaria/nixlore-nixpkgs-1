From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vapoursynth: Simplify plugin loading
Date: Wed, 07 Aug 2024 14:10:52 +0000
Message-ID: <332800.c2273574828@nixpkgs.nixlore.dev>
In-Reply-To: <332800@nixpkgs.nixlore.dev>
References: <332800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332800#issuecomment-2273574828
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc: @tadeokondrak who came up with the `vapoursynth.withPlugins` interface.

lgtm, the weak symbol was the important part and that stays. Good cleanup here
