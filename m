From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: godot-mono: Couldn't find a valid ICU package installed on the system
Date: Mon, 31 Mar 2025 13:14:33 +0000
Message-ID: <393332.c2766194036@nixpkgs.nixlore.dev>
In-Reply-To: <393332@nixpkgs.nixlore.dev>
References: <393332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393332#issuecomment-2766194036
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That looks like it's loading the correct libicu.  Do you get any ICU errors when running `dotnet --info`?

If not, I suggest running `LD_DEBUG` and `strace` on godot itself when it gets the error to compare with the above.  If it's still not clear what's going on, maybe share the full strace log?
