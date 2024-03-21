From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.deferredModuleWith: allow specialArgs
Date: Thu, 21 Mar 2024 10:29:52 +0000
Message-ID: <297638.r1951656317@nixpkgs.nixlore.dev>
In-Reply-To: <297638@nixpkgs.nixlore.dev>
References: <297638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297638#pullrequestreview-1951656317
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Am I correct to assume that this is only needed for documentation?

Please also update `nixos/doc/manual/development/option-types.section.md` and add a test case.
Here's an example of how to test the (input for) generated docs: https://github.com/NixOS/nixpkgs/pull/284551/files#diff-687ddd3ea6132d0722354dcf4db83292a9cce187f23e8961911f2997f2055db7R108-R109
