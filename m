From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.pkgs.spacy
Date: Mon, 29 Jan 2024 14:28:17 +0000
Message-ID: <284774.c1914806675@nixpkgs.nixlore.dev>
In-Reply-To: <284774@nixpkgs.nixlore.dev>
References: <284774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284774#issuecomment-1914806675
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dependencies are checked on the resulting wheel, because that provides the metadata in a unified way.

EIther way: spacy builds again after reverting preshed.
