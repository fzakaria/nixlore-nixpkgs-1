From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Instructions for running a Synapse server are wrong
Date: Fri, 02 Feb 2024 02:57:53 +0000
Message-ID: <285688.c1922705858@nixpkgs.nixlore.dev>
In-Reply-To: <285688@nixpkgs.nixlore.dev>
References: <285688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285688#issuecomment-1922705858
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The proper way to fix this would probably be to allow running arbitrary SQL code on every postgres startup and in there create the database if it does not exist.

This could be executed from matrix-synapse with the postgres user but that's pretty hacky and would diverge from the standard database creation way a lot.
