From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeNugetSource: Avoid infinite recursion in meta
Date: Sat, 30 Dec 2023 14:08:35 +0000
Message-ID: <277635.c1872534806@nixpkgs.nixlore.dev>
In-Reply-To: <277635@nixpkgs.nixlore.dev>
References: <277635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277635#issuecomment-1872534806
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'm in favor of removing this license attribute, it didn't often provide any useful information, since most nuget packages don't report their license info.
