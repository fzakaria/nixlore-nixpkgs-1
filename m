From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/backport: avoid broken korthout/backport-action output
Date: Sun, 04 May 2025 17:34:03 +0000
Message-ID: <404159.c2849330879@nixpkgs.nixlore.dev>
In-Reply-To: <404159@nixpkgs.nixlore.dev>
References: <404159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404159#issuecomment-2849330879
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Indeed, it no longer applies the label if the backport failed: #368478

I realized the test actually had the old label still set, so not really testing what we wanted to see. **But**, I repeated it with removing the label before and it did indeed fix it.
