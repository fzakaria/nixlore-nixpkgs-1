From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add unrar license and use
Date: Tue, 23 Jul 2024 11:11:03 +0000
Message-ID: <328698.rc1687872266@nixpkgs.nixlore.dev>
In-Reply-To: <328698.patch.864145c149e6@nixpkgs.nixlore.dev>
References: <328698@nixpkgs.nixlore.dev> <328698.patch.864145c149e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328698#discussion_r1687872266
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -1223,6 +1223,13 @@ in mkLicense lset) ({
>      fullName = "The Unlicense";
>    };
>  
> +  unrar = {
> +    fullName = "UnRAR - free utility for RAR archives: License for use and distribution of FREEWARE version";
> +    url = "https://www.rarlab.com/rar/unrarsrc-7.0.9.tar.gz";

Maybe we could link to <https://fedoraproject.org/wiki/Licensing:Unrar>, which has the text. I think this would be okay since we use SPDX and OSI links for some licences. On the other had it does have editorial commentary :)
