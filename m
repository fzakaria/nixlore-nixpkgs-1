From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.fints: 4.0.0 -> 4.1.0
Date: Sat, 06 Jul 2024 21:22:24 +0000
Message-ID: <299901.c2211972932@nixpkgs.nixlore.dev>
In-Reply-To: <299901@nixpkgs.nixlore.dev>
References: <299901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299901#issuecomment-2211972932
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can just patch out these two decorators and their import.

https://github.com/search?q=repo%3Araphaelm%2Fpython-fints+document_enum&type=code
