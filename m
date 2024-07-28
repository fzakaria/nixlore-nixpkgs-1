From: "pkern" <pkern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop: 1.11.70 -> 1.11.71
Date: Sun, 28 Jul 2024 15:05:38 +0000
Message-ID: <328079.c2254549742@nixpkgs.nixlore.dev>
In-Reply-To: <328079@nixpkgs.nixlore.dev>
References: <328079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328079#issuecomment-2254549742
X-GitHub-Login: pkern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll note that this and #328152 broke the use of Firefox ESR 115 with Element web (i.e. subject to https://github.com/element-hq/element-web/issues/27684). https://github.com/element-hq/element-web/pull/27803 adds a polyfill to restore compatibility.
