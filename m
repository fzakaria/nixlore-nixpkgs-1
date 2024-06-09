From: "HPRIOR" <HPRIOR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: citrix_workspace: webcam redirection unavailable for zoom
Date: Sun, 09 Jun 2024 12:19:34 +0000
Message-ID: <318504.c2156510063@nixpkgs.nixlore.dev>
In-Reply-To: <318504@nixpkgs.nixlore.dev>
References: <318504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318504#issuecomment-2156510063
X-GitHub-Login: HPRIOR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> are you running into an issue or is this theoretical?

My webcam doesn't work through the VDI. I noticed [this section](https://wiki.archlinux.org/title/citrix#Microsoft_Teams_audio_redirection_troubleshooting) in the arch wiki, which mentions `HdxRtcEngine` as a possible cause of audio redirection problems. I'm not sure if this is the cause of my problem, but did some digging in the store and  found the missing dependencies. 

The `HdxRtcEngine` is running on my system. However, the PID keeps changing - not sure if this is due to it crashing and restarting.
