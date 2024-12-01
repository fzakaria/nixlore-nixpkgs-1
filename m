From: "vincent-thomas" <vincent-thomas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: firefox
Date: Sun, 01 Dec 2024 21:53:00 +0000
Message-ID: <360797.c2510266704@nixpkgs.nixlore.dev>
In-Reply-To: <360797@nixpkgs.nixlore.dev>
References: <360797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360797#issuecomment-2510266704
X-GitHub-Login: vincent-thomas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does the failure relate to firefox?
> 
> ```
> Error: missing required environment variable $PRE_SWITCH_CHECK
> 
> Caused by:
>     environment variable not found
> warning: error(s) occurred while switching to the new configuration
> ```

The thing is that this appeared after modifiyng **ONLY** the firefox nixos settings.
