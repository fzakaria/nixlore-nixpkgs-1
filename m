From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: marimo
Date: Thu, 11 Jan 2024 19:34:56 +0000
Message-ID: <279873.c1887838442@nixpkgs.nixlore.dev>
In-Reply-To: <279873@nixpkgs.nixlore.dev>
References: <279873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279873#issuecomment-1887838442
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like a great package, but it sadly uses PNPM for its frontend.
Nixpkgs AFAIK doesn't currently have an official way of packaging apps using PNPM.
A possible solution would be to have an update-script, which always generates a `package-lock.json`, so that the usual `buildNpmPackage` builder can be used.
