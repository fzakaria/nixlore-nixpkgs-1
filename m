From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zed-editor: 0.174.5 -> 0.174.6
Date: Fri, 21 Feb 2025 09:36:04 +0000
Message-ID: <383717.c2674048452@nixpkgs.nixlore.dev>
In-Reply-To: <383717@nixpkgs.nixlore.dev>
References: <383717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383717#issuecomment-2674048452
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Maybe simply add `cland` to `nativeBuildInputs` then?
> 
> I don't think we need to give Zed special linker treatment if our default linker works fine, so removing the setting (as I did in my above linked diff) seems to be more in line with what we'd usually do in nixpkgs.

That is probably better indeed!
