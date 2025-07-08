From: "02strich" <02strich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hostname-debian: set main program and use in more places
Date: Tue, 08 Jul 2025 19:00:13 +0000
Message-ID: <422282.c3049998318@nixpkgs.nixlore.dev>
In-Reply-To: <422282@nixpkgs.nixlore.dev>
References: <422282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422282#issuecomment-3049998318
X-GitHub-Login: 02strich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `xdg-utils` which beforehand worked on darwin, but no longer does (as `hostname-debian` isn't available for darwin). I believe that `xdg-utils` should be able to run on darwin - is that a case where the package should use nettools then?
