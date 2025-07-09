From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eudic: resolve inability to play pronunciation audio
Date: Wed, 09 Jul 2025 15:33:41 +0000
Message-ID: <423322.c3053106052@nixpkgs.nixlore.dev>
In-Reply-To: <423322@nixpkgs.nixlore.dev>
References: <423322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423322#issuecomment-3053106052
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Then please merge your two commit into one.
> > It seems that there is no precedent for separating the refactoring behavior separately, and you haven't made any significant changes that require splitting for easier understanding.
> 
> this a refactor and a fix

I fully agree with @emaryn. It's great that those two are split into two commits and it would be actively **bad to merge them**.
