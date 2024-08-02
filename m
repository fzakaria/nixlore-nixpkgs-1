From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Sysusers only for sysusers
Date: Fri, 02 Aug 2024 06:21:57 +0000
Message-ID: <328926.c2264648325@nixpkgs.nixlore.dev>
In-Reply-To: <328926@nixpkgs.nixlore.dev>
References: <328926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328926#issuecomment-2264648325
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 
> ```
>        assertion = !opts.isNormalUser;
>         message = "systemd-sysusers doesn't create normal users. You can currently only use it to create system users.";
> ```
> 
> First of all, the above assertion is pretty cruel to devs, I had no idea which user is blocking my build so adding "${_username}" as a prefix mite be kind to all of us.

Makes sense. Could you make a pull request?
