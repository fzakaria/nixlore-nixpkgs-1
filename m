From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5: 1.14.3 -> 1.14.4.3
Date: Tue, 28 May 2024 06:28:38 +0000
Message-ID: <309595.c2134438066@nixpkgs.nixlore.dev>
In-Reply-To: <309595@nixpkgs.nixlore.dev>
References: <309595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309595#issuecomment-2134438066
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Thanks for checking. I should report this, but not sure where - gdal or hdf5 ?
> 
> gdal-3.9.0 has been released in beginning of May. Is it an option to update to 3.9.0 instead (and hope that the issue disapears)?

Unfortunately, GDAL 3.9.0 is breaking some packages (https://github.com/NixOS/nixpkgs/pull/311310). But it can be worth of checking if it fails with hdf5 1.14.4.3. I'll try to build it now and will report back.
