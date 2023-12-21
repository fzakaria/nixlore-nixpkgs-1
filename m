From: "lodi" <lodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMFFull: remove legacy CSM attribute, add `tlsSupport`
Date: Thu, 21 Dec 2023 18:47:01 +0000
Message-ID: <272340.c1866782304@nixpkgs.nixlore.dev>
In-Reply-To: <272340@nixpkgs.nixlore.dev>
References: <272340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272340#issuecomment-1866782304
X-GitHub-Login: lodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay that makes sense, thanks.  If CSM is directly in conflict with the other security features I agree it shouldn't be part of OVMFFull.  I think it also makes sense that "compatibility" features aren't necessarily part of the "full" package, as long as the "full" package includes all the other legitimate features like TLS.
