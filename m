From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 4.7.0.4312 -> 2024.8.5191
Date: Thu, 03 Oct 2024 19:48:44 +0000
Message-ID: <344875.c2392205879@nixpkgs.nixlore.dev>
In-Reply-To: <344875@nixpkgs.nixlore.dev>
References: <344875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344875#issuecomment-2392205879
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if a compilation step of some sort is getting missed.

yep just looked this up quickly, gotta use `glib-compile-schemas` it seems

https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20glib-compile-schemas&type=code
