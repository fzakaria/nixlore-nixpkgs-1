From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Ultimate Vocal Remover
Date: Thu, 18 Jan 2024 18:27:59 +0000
Message-ID: <281567.c1899000799@nixpkgs.nixlore.dev>
In-Reply-To: <281567@nixpkgs.nixlore.dev>
References: <281567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281567#issuecomment-1899000799
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I tried packaging this a few months earlier.
Other than the fact that there are a lot of unpackaged dependencies used, the main issue was that it was trying to download models and other files to the install folder, which is not allowed. I tried patching it out to use a directory, like `~/.uvr-cache`, but never got it to actually work :/
Might take another look at it and see if anything's changed since I last tried.
