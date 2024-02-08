From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dae: 0.4.0 -> 0.6.0rc2
Date: Thu, 08 Feb 2024 13:24:37 +0000
Message-ID: <287239.c1934119972@nixpkgs.nixlore.dev>
In-Reply-To: <287239@nixpkgs.nixlore.dev>
References: <287239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287239#issuecomment-1934119972
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Does this version function properly on your device?
>
> Yes, I had deployed `0.5.1` on one of my proxmox vm for more than a week, without any issues.
>
> > it fails to filter connections effectively.
>
> Did you means the [routing](https://github.com/daeuniverse/dae/blob/main/docs/zh/configuration/routing.md) config will not works for you? If so, will try to reproduce on my vm (Seems also works fine for me).

The manifestation is a connectivity check failure, as well as unsuccessful curl requests, it is unable to capture any connections from the host. Not only me find this issue. I'm trying to bisect commits. May need to add module options if there are changes that affect compatibility. FWIW the log of testing dae main HEAD: <https://pb.nyaw.xyz/pleasing-crayfish.txt> and my config file <https://pb.nyaw.xyz/climbing-seahorse.txt>.
