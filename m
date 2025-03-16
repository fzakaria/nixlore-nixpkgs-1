From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311: fix _ctypes build on darwin
Date: Sun, 16 Mar 2025 20:12:45 +0000
Message-ID: <390454.c2727626882@nixpkgs.nixlore.dev>
In-Reply-To: <390454@nixpkgs.nixlore.dev>
References: <390454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390454#issuecomment-2727626882
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change looks fine. If other things do this kind of check (for `$SDKROOT/usr/include/ffi`), we can consider adding libffi to the SDK-propagated libraries (or just to its headers). It’s easier if it’s not though.
