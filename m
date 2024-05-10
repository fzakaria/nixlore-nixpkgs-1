From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duplicity: Fix finding Gio typelib
Date: Fri, 10 May 2024 14:40:33 +0000
Message-ID: <310514.c2104731520@nixpkgs.nixlore.dev>
In-Reply-To: <310514@nixpkgs.nixlore.dev>
References: <310514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310514#issuecomment-2104731520
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Openrazer got almost same issue, but with `ImportError: cannot import name GLib, introspection typelib not found` if I'm trying to manually calling it. #310205
