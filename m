From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: add soxr resampler support
Date: Sun, 22 Oct 2023 08:30:06 +0000
Message-ID: <262688.r1691393093@nixpkgs.nixlore.dev>
In-Reply-To: <262688@nixpkgs.nixlore.dev>
References: <262688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262688#pullrequestreview-1691393093
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
> nix path-info -sSh nixpkgs#mpd                                                                                                                                                
/nix/store/33s4yqg0vw1zfdv6ras2c55m2pcmyasn-mpd-0.23.13-man	  5.2K	  5.2K
/nix/store/mmab701vmmply7chxd89bhl5dzskp87z-mpd-0.23.13    	  2.1M	673.3M
> nix path-info -sSh github:YellowOnion/nixpkgs/mpd-fix#mpd                                                                                                                     
/nix/store/5gysdj6x6pqprwlaslkki32jfibjs45h-mpd-0.23.14    	  2.1M	684.5M
/nix/store/wlygq8cdrmp9k839ail0d3y1dy4mnbw9-mpd-0.23.14-man	  5.2K	  5.2K
```

Reviewed-by: tobim <tobim@users.noreply.github.com>
