From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vesktop: Still laggy on nixos
Date: Sun, 02 Feb 2025 20:54:35 +0000
Message-ID: <378829.c2629551230@nixpkgs.nixlore.dev>
In-Reply-To: <378829@nixpkgs.nixlore.dev>
References: <378829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378829#issuecomment-2629551230
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try updating Vencord in the client to https://github.com/Vendicated/Vencord/commit/6cccb54ffcd77c51ccae236420f4df0da8fa616f? Seems that fixed some performance issues recently

Otherwise as said above, there isn't much we can do here. By default, Vesktop will use it's own Vencord and not the one from Nixpkgs; if there are performance issues, it's likely something to do with Electron and your graphics driver, or Vencord itself
