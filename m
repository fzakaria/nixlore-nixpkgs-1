From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victoriametrics: harden systemd unit, add more options.
Date: Sun, 27 Oct 2024 18:22:04 +0000
Message-ID: <350737.c2440126158@nixpkgs.nixlore.dev>
In-Reply-To: <350737@nixpkgs.nixlore.dev>
References: <350737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350737#issuecomment-2440126158
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think it would be a good idea to either shared a set of definitions, or remove used options from the copied file..
> 
> Isn't the reason for the equivalent configuration that VM uses the prometheus libraries internally? If so, I'm inclined to agree.


i also understood that we are trying to do that, so that we can share.
When we blindly copy the file, i bet they will diverge over time.

Is there actually any option that is currently supported by Prometheus but not by VM, so that there is actually a reason in having two files?

Or we could import the prometheus one and remove unsupported options (if that is possible)?

About the rest of the PR, i did not yet had time to try it out (atm very time limited for coding around and id like to try migrate my config before giving more feedback).
