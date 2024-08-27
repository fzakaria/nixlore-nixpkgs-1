From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npmInstallHook: extract nodejsInstall{Manuals,Executables}
Date: Tue, 27 Aug 2024 17:58:55 +0000
Message-ID: <336644.c2313191645@nixpkgs.nixlore.dev>
In-Reply-To: <336644@nixpkgs.nixlore.dev>
References: <336644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336644#issuecomment-2313191645
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should this maybe target `staging`? I know the number of rebuilds is quite high, but most node packages should build quite quickly. Just let me know if I need to perform the "staging ritual" 👍

Nee I'd keep it this way... I think the Nodejs contributors should give their on eye on this - let's give them a few days:

@lilyinstarlight @yu-re-ka @SuperSandro2000
