From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sunshine module does not autostart
Date: Thu, 05 Sep 2024 19:40:32 +0000
Message-ID: <339865.c2332501109@nixpkgs.nixlore.dev>
In-Reply-To: <339865@nixpkgs.nixlore.dev>
References: <339865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339865#issuecomment-2332501109
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, can confirm the service does not automatically start after enabling.
> 
> These rules must need some work, but I'll have to read more or just start playing with it.
> 
> ```
>       wantedBy = mkIf cfg.autoStart [ "graphical-session.target" ];
>       partOf = [ "graphical-session.target" ];
>       wants = [ "graphical-session.target" ];
>       after = [ "graphical-session.target" ];
> ```

Thanks I thought I was going crazy lol
