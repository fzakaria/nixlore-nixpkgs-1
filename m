From: "pathob" <pathob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omada-software-controller: init at 6.3.0.45
Date: Fri, 11 Apr 2025 12:49:13 +0000
Message-ID: <345652.c2796824624@nixpkgs.nixlore.dev>
In-Reply-To: <345652@nixpkgs.nixlore.dev>
References: <345652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345652#issuecomment-2796824624
X-GitHub-Login: pathob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @nazarewk Would you be able to test and review again? And maybe merge?
> 
> I can try running it again, but:
> 
> 1. I'm not a NixOS maintainer (cannot merge),
> 2. I have just a single AP that I found time to configure directly (without a controller) only last week so I might not find time to run the controller again until after Easter

1. Ahh, I thought being in the NixOS/nixpkgs-maintainers group makes someone a maintainer.
2. Of course it would be nice to have someone testing it with real hardware, but being able to start the controller should possibly be enough. I think the only thing else that could go wrong are the used ports and I'm using the controller since half a year now with backups, updates, etc. without any issues:

![image](https://github.com/user-attachments/assets/ce786bbf-984c-4b02-8dc0-a598833513fb)
