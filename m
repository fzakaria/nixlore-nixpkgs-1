From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchPypi: passthru pname, version and format
Date: Tue, 19 Nov 2024 11:39:05 +0000
Message-ID: <357204.c2485477136@nixpkgs.nixlore.dev>
In-Reply-To: <357204@nixpkgs.nixlore.dev>
References: <357204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357204#issuecomment-2485477136
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is preferable to overwrite the whole source, given that inheriting from the old fetcher breaks, when the original package migrates to another fetcher. This is a pretty common occurrence in the python package set.
