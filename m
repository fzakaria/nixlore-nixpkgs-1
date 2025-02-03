From: "joostn" <joostn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mlt:Add GDK and pango
Date: Mon, 03 Feb 2025 09:58:51 +0000
Message-ID: <377764.c2630474071@nixpkgs.nixlore.dev>
In-Reply-To: <377764@nixpkgs.nixlore.dev>
References: <377764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377764#issuecomment-2630474071
X-GitHub-Login: joostn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for that, I merged master in an attempt to get rid of the failed nixfmt_check.

Now that I look again, I must admit that I don't understand if pango and gdkpixbuf should also be added buildInputs.

Maybe we should make it an optional dependency? Then it will only affect shotcut.
