From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: atop (cross)
Date: Sat, 30 Nov 2024 16:49:49 +0000
Message-ID: <360024.c2509035869@nixpkgs.nixlore.dev>
In-Reply-To: <360024@nixpkgs.nixlore.dev>
References: <360024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360024#issuecomment-2509035869
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! It looks like that was already done in Atoptool/atop@eec97d53d3ed1c2cba036b90e4c7bd2409658080, but that alone didn't fix it, which confused my bisect. It looks like `pkg-config` has to be moved to `nativeBuildInputs`. https://github.com/NixOS/nixpkgs/pull/360488 fixes it.
