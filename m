From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regreet - use lib.mkDefault for GTK theme options
Date: Wed, 21 Aug 2024 03:34:26 +0000
Message-ID: <335889.r2249606902@nixpkgs.nixlore.dev>
In-Reply-To: <335889@nixpkgs.nixlore.dev>
References: <335889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335889#pullrequestreview-2249606902
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think users should switch to using the new `programs.regreet.{cursorTheme,font,iconTheme,theme}.*` options instead of adding `mkDefault` here.

I think that we shouldn't add `mkDefault` on these options as users should be explicit that they don't want to use these options.
