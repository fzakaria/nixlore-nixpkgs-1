From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoVendor should apply patches before changing to cargoRoot
Date: Thu, 30 Jan 2025 16:28:25 +0000
Message-ID: <377975.c2624973826@nixpkgs.nixlore.dev>
In-Reply-To: <377975@nixpkgs.nixlore.dev>
References: <377975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377975#issuecomment-2624973826
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais isn't this the order we want?
1. cd sourceRoot
2. apply patches
3. cd cargoRoot
4. rest of the logic

This should be the order it is done currently.
