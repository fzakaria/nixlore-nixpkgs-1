From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.fetchCargoVendor: allow duplicated dependencies
Date: Fri, 04 Jul 2025 09:58:32 +0000
Message-ID: <387337.c3035299030@nixpkgs.nixlore.dev>
In-Reply-To: <387337@nixpkgs.nixlore.dev>
References: <387337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387337#issuecomment-3035299030
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tested this patch today on a project where it was running into the `failed to create symbolic link` error and it fixed it successfully.
> 
> EDIT: Though I'm now running into an error like this:
> 
> ```
>  error: failed to select a version for the requirement `cfg-if = "^1.0"` (locked to 1.0.0)
> ```
> 
> Not sure if this is related to the fetching or not

If this is a public project, please share a link to it.
If not, please share some more details/logs.
