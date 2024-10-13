From: "ngerstle" <ngerstle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victoriametrics: add storageLocation setting
Date: Sun, 13 Oct 2024 23:22:38 +0000
Message-ID: <347597.c2409315833@nixpkgs.nixlore.dev>
In-Reply-To: <347597@nixpkgs.nixlore.dev>
References: <347597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347597#issuecomment-2409315833
X-GitHub-Login: ngerstle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if i understand StateDirectory correctly its name just defines what name it should have in `/var/lib`. I think we need to set ReadWritePath in case we want to select a non default storageLocation.
> 
> As you said that you are trying to use VM in an impermanence setup and want to move it, have you tested that out? I suggest that we verify that the option does actually work instead of adding it (untested?) for possible future use, as others might fall into deep rabbit holes when trying to use that option.

You're entirely right, and I'll test ReadWritePath.

I've been testing, and while I've got it running in tmpfs, the `StateDirectory` option is not an option.
