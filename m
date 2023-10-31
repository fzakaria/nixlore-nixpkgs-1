From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: llvm-ffi switch to LLVM-16
Date: Tue, 31 Oct 2023 02:19:01 +0000
Message-ID: <262690.c1786330942@nixpkgs.nixlore.dev>
In-Reply-To: <262690@nixpkgs.nixlore.dev>
References: <262690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262690#issuecomment-1786330942
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thielema I think I remember seeing various comments about this, but could you remind me why this is necessary again?  Could you also write it as a comment in the source code so that the next person that finds this will know what is up?

@ofborg build haskellPackages.llvm-ffi

_edit_: Oh hmm, do you also have to mark `haskellPackages.llvm-ffi` as non-broken?
