From: "xcccdjsn" <xcccdjsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rnote package : settings are not saved
Date: Thu, 02 Jan 2025 00:54:00 +0000
Message-ID: <369962.c2567204779@nixpkgs.nixlore.dev>
In-Reply-To: <369962@nixpkgs.nixlore.dev>
References: <369962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369962#issuecomment-2567204779
X-GitHub-Login: xcccdjsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I couldn't reproduce it :(
> 
>  2025-01-01.16-00-41.mp4 
> Do you (or from the upstream issue @xcccdjsn) use NixOS (the distribution) or just the Nix package manager on another distro?
> 
> The the data should be saved when you have dconf enabled, can you check `dconf dump /com/github/flxzt/rnote/`?
> 
> When launching `rnote` from a terminal, do you see anything unusual like it failing to save the dconf values?
> 
> In the upstream issue you mentioned `glib-compile-schemas`, I will look into this in the future. I see other packages using this, so it could be a fix for the issue.



> I couldn't reproduce it :(
> 
>  2025-01-01.16-00-41.mp4 
> Do you (or from the upstream issue @xcccdjsn) use NixOS (the distribution) or just the Nix package manager on another distro?
> 
> The the data should be saved when you have dconf enabled, can you check `dconf dump /com/github/flxzt/rnote/`?
> 
> When launching `rnote` from a terminal, do you see anything unusual like it failing to save the dconf values?
> 
> In the upstream issue you mentioned `glib-compile-schemas`, I will look into this in the future. I see other packages using this, so it could be a fix for the issue.

Yes, I use nixos.

No, I'll do it later.

No. 

Thank you your reply! I am quite busy at the moment and will likely try again in a few days.
