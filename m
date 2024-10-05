From: "tamara-schmitz" <tamara-schmitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: add lv2 path env var
Date: Sat, 05 Oct 2024 13:57:32 +0000
Message-ID: <346137.c2395067509@nixpkgs.nixlore.dev>
In-Reply-To: <346137@nixpkgs.nixlore.dev>
References: <346137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346137#issuecomment-2395067509
X-GitHub-Login: tamara-schmitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have been looking at the code, and I guess the way to go would be to add a patch for lilv instead of going the environment variable way (which is specific to Ardour).
> 
> The place to adapt/patch is: https://github.com/lv2/lilv/blob/master/src/lilv_config.h#L29
> 
> Then also all the other applications that depend on lilv will find the plugins on NixOs.
> 
> I will close this PR and reopen one with a patch for lilv.

Fair choice!
