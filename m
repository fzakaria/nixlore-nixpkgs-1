From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-04-22
Date: Thu, 02 May 2024 08:18:26 +0000
Message-ID: <306080.c2089875400@nixpkgs.nixlore.dev>
In-Reply-To: <306080@nixpkgs.nixlore.dev>
References: <306080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306080#issuecomment-2089875400
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Uh, the dependency on variables pointing to GIR... I suspect that will be cumbersome for python3 stuff, e.g. now this thing won't work by itself anymore: `from gi.repository import GLib` (you'll need a wrapper).

To my knowledge you always needed the wrapper for applications for gobject stuff to work.
