From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 13 Jul 2024 13:13:04 +0000
Message-ID: <307880.c2226895443@nixpkgs.nixlore.dev>
In-Reply-To: <307880@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#issuecomment-2226895443
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aside from the .NET change, I have also updated the default hardening flags for Darwin to reflect that PIE is enabled by default. That has been the case since 10.7, but adding it to the hardening flags makes it explicit.

If you’re already going to be causing mass rebuilds, then why not do some housekeeping while you’re at it? 🙂
