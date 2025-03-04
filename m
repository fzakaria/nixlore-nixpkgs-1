From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: godot_4-mono : dotnet-sdk_6 is EOL (marked insecure)
Date: Tue, 04 Mar 2025 15:15:22 +0000
Message-ID: <365975.c2697984694@nixpkgs.nixlore.dev>
In-Reply-To: <365975@nixpkgs.nixlore.dev>
References: <365975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365975#issuecomment-2697984694
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/387031

I ended up adding the ref packages to the lock file as discussed above.  Now that .net 6 is EOL the versions should never change.
