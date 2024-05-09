From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjfx{11,17,19,20,21,22}: fix build when withWebKit is enabled
Date: Thu, 09 May 2024 13:23:22 +0000
Message-ID: <300573.c2102656312@nixpkgs.nixlore.dev>
In-Reply-To: <300573@nixpkgs.nixlore.dev>
References: <300573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300573#issuecomment-2102656312
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since it works, can we enable withWebKit by default?

I would prefer not to. Nobody is maintaining these packages properly, and WebKit is the biggest cause of security issues from OpenJavaFX.
