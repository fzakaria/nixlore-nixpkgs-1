From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regreet - use lib.mkDefault for GTK theme options
Date: Thu, 22 Aug 2024 09:47:59 +0000
Message-ID: <335889.c2304241488@nixpkgs.nixlore.dev>
In-Reply-To: <335889@nixpkgs.nixlore.dev>
References: <335889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335889#issuecomment-2304241488
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think users should switch to using the new `programs.regreet.{cursorTheme,font,iconTheme,theme}.*` options instead of adding `mkDefault` here.

Why do we have explicit options for freeform modules? Those should be moved into the settings type.
