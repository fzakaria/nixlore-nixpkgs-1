From: "lodi" <lodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMFFull: remove legacy CSM attribute, add `tlsSupport`
Date: Thu, 07 Dec 2023 19:15:06 +0000
Message-ID: <272340.c1845957564@nixpkgs.nixlore.dev>
In-Reply-To: <272340@nixpkgs.nixlore.dev>
References: <272340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272340#issuecomment-1845957564
X-GitHub-Login: lodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, what do you guys think about this version?  I reintroduced OVMFSecure, but also added tlsSupport to OVMFFull so that the name matches the expected config.

I think the extra build time is worth it because this is targeting different use cases:

* OVMF: linux, etc.  Most common.
* OVMFSecure: windows.  Very common.
* OVMFFull: not sure exactly who uses this but I don't want to break their workflow.
