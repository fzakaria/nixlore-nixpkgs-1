From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: godot-mono: Couldn't find a valid ICU package installed on the system
Date: Sat, 29 Mar 2025 14:33:47 +0000
Message-ID: <393332.c2763392407@nixpkgs.nixlore.dev>
In-Reply-To: <393332@nixpkgs.nixlore.dev>
References: <393332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393332#issuecomment-2763392407
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you happen to have `DOTNET_SYSTEM_GLOBALIZATION_INVARIANT=1` set when you ran those tests?  It doesn't seem to be trying to load ICU at all.
