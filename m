From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xarcan: bump and add update script
Date: Tue, 30 Apr 2024 11:36:12 +0000
Message-ID: <307792.c2085063133@nixpkgs.nixlore.dev>
In-Reply-To: <307792@nixpkgs.nixlore.dev>
References: <307792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307792#issuecomment-2085063133
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest you do not mix upgrade of a package and adding an update script. It is better to just add the update script and then, see if the update script is going to properly upgrade the package.
