From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMFFull: remove legacy CSM attribute, add `tlsSupport`
Date: Thu, 07 Dec 2023 19:23:33 +0000
Message-ID: <272340.c1845969083@nixpkgs.nixlore.dev>
In-Reply-To: <272340@nixpkgs.nixlore.dev>
References: <272340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272340#issuecomment-1845969083
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not really convinced by OVMFFull usefulness, we have the OVMFSecure variant in lanzaboote already. It'd make more sense to me that for example the OVMFSecure contains the TLS code rather than HTTP only.

So I'd ask we discuss this longer (I am on mobile so I cannot expand) so please wait before we merge and let's examine the things here.

First question should be: who uses OVMFFull today and for what? SourceGraph should answer this.

Note that OVMFFull is exactly OVMFSecure on non-x86 systems BTW.
