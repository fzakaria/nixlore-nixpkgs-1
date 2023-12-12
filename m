From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: init boot counting
Date: Tue, 12 Dec 2023 17:20:54 +0000
Message-ID: <273062.c1852476586@nixpkgs.nixlore.dev>
In-Reply-To: <273062@nixpkgs.nixlore.dev>
References: <273062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273062#issuecomment-1852476586
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @JulienMalka documenting the behavior seems good to me. If it's understood, people can also "use" specializations as a configuration to try with boot counting.

Exactly, it's even not unlikely that a main generation doesn't reach `boot-complete` for some reason but that one of its specialisations does. 

@RaitoBezarius even told me even about some usecases where you could do that by design (have for example one different kernel version by specialisation)
