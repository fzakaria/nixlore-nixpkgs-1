From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bug(wyoming-faster-whisper): ValueError: This CTranslate2 package was not compiled with CUDA support
Date: Mon, 09 Dec 2024 16:01:31 +0000
Message-ID: <363601.c2528501221@nixpkgs.nixlore.dev>
In-Reply-To: <363601@nixpkgs.nixlore.dev>
References: <363601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363601#issuecomment-2528501221
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely an instance of https://github.com/NixOS/nixpkgs/issues/334180. Feel free to comment if loading nvidia_uvm doesn't fix the situation.
