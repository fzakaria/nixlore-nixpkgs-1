From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using `finalAttrs.src.tag` breaks if `src` is overriden to use `rev`
Date: Tue, 25 Feb 2025 15:54:51 +0000
Message-ID: <367739.c2682476435@nixpkgs.nixlore.dev>
In-Reply-To: <367739@nixpkgs.nixlore.dev>
References: <367739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367739#issuecomment-2682476435
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there is very little to argue against using the value that defines `src.tag` (e.g. `version`) directly rather than using `src.tag` as a proxy for said value. It's simpler, cleaner and categorically does not exhibit this issue or any issue like it.
