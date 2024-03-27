From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mousecape: init at 1813
Date: Wed, 27 Mar 2024 00:07:58 +0000
Message-ID: <299032.c2021684755@nixpkgs.nixlore.dev>
In-Reply-To: <299032@nixpkgs.nixlore.dev>
References: <299032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299032#issuecomment-2021684755
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this package doesn't conform to https://github.com/NixOS/nixpkgs/tree/master/pkgs#category-hierarchy regarding it's location. it needs to be moved to by-name. the os-specific area contains mostly system level libraries and apps and while there is no guidance to what goes here in the upper level pkg readme the docs are clear that new apps go under `by-name`.
