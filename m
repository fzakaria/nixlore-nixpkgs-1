From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC >= 9.6 TemplateHaskell doesn't work in pkgsStatic
Date: Thu, 24 Jul 2025 11:00:17 +0000
Message-ID: <275304.c3113021728@nixpkgs.nixlore.dev>
In-Reply-To: <275304@nixpkgs.nixlore.dev>
References: <275304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275304#issuecomment-3113021728
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since these have been merged a year ago, are you saying that TH in GHC 9.12 should just work for us? Because it doesn't, we have the same problems as in earlier versions.

Edit: Ah, now I see it needs a 3rd MR, which is not merged, yet, OK.

Instead #383165 fixes TH for `pkgsStatic` from GHC 9.6 onwards and works well.
