From: "sengmann" <sengmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: calibre-web: forced location of appData
Date: Sat, 19 Apr 2025 19:37:37 +0000
Message-ID: <380421.c2816839555@nixpkgs.nixlore.dev>
In-Reply-To: <380421@nixpkgs.nixlore.dev>
References: <380421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380421#issuecomment-2816839555
X-GitHub-Login: sengmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hanckmann I think your problem might be fixed. Using an absolute path should work, see https://github.com/NixOS/nixpkgs/blob/11a695488ef387dc652cce4cf88f0c467bc0e34b/nixos/modules/services/web-apps/calibre-web.nix#L10
