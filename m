From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-initrd: deprecate strip
Date: Sat, 17 May 2025 20:15:33 +0000
Message-ID: <404512.c2888566894@nixpkgs.nixlore.dev>
In-Reply-To: <404512@nixpkgs.nixlore.dev>
References: <404512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404512#issuecomment-2888566894
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why are we removing this? If it causes a problem for some configuration, they can just disable stripping. systemd-initrd has steadily grown in size over time and I'm not exactly eager to make it even larger.
> 
> EDIT: Oh, I was the one who suggested disabling stripping. Goes to show how conflicted I feel about this :P I guess it's fine to just get rid of it if others feel that way.

Still think it would have been a good idea just to disable it by default and then add a warning tbh
