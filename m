From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ente-auth: 4.0.2 -> 4.1.6
Date: Thu, 21 Nov 2024 14:27:29 +0000
Message-ID: <357503.c2491362349@nixpkgs.nixlore.dev>
In-Reply-To: <357503@nixpkgs.nixlore.dev>
References: <357503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357503#issuecomment-2491362349
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Currently in draft mode as it does not build yet.
> 
> ```
> error: hash mismatch in fixed-output derivation '/nix/store/ihbvpyw1ammkfxj1jzwyx1vm0vb5z5jb-pub-sqflite-2.3.3+2.drv':
>          specified: sha256-TdvCtEO7KL1R2oOSwGWllmS5kGCIU5CkvvUqUJf3tUc=
>             got:    sha256-+XTVtkFJ94VifwnutvUuAqqiyWwrcEiZ3Uz0H4D9zWA=
> error: hash mismatch in fixed-output derivation '/nix/store/qx291zbh1gvkgbjv5gkkm0507fhb2987-source.drv':
>          specified: sha256-6fJ0OAZ9p8+zanPl39p3VX9xUMGV47klcwfEnwyRX98=
>             got:    sha256-ytKGRsBhKD/GfaWiFvhT0g+UzG7mZI100Ws1GBibsxI=
> ```

I got these hashes too, not sure why they changed, last update to the auth-v4.1.0 branch was 2 weeks ago.
