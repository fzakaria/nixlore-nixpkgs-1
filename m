From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gplates while loading shared libraries: libSM.so.6
Date: Wed, 31 Jan 2024 21:55:28 +0000
Message-ID: <285373.c1920041486@nixpkgs.nixlore.dev>
In-Reply-To: <285373@nixpkgs.nixlore.dev>
References: <285373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285373#issuecomment-1920041486
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably adding `libSM` to `buildInputs` and/or adding `autoPatchelfHook` to `nativeBuildInputs` might help, but I'm too tired to debug tonight. I'll look into it in the next few days.
