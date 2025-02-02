From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.django-registration: remove (incorrect) disabled attribute
Date: Sun, 02 Feb 2025 22:04:24 +0000
Message-ID: <378944.c2629577342@nixpkgs.nixlore.dev>
In-Reply-To: <378944@nixpkgs.nixlore.dev>
References: <378944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378944#issuecomment-2629577342
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Though I don't think we usually specify supported versions like this.
> Imagine setting this for every Python package... eventually there would just be a treewide to bump it to 3.15, defeating the whole point?

I am very much in favor of getting rid of `disabled` everywhere.
Let's remove it.
