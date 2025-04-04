From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nebula: Systemd Service cannot access key file [permission denied] making module unusable
Date: Fri, 04 Apr 2025 19:45:22 +0000
Message-ID: <396108.c2779605111@nixpkgs.nixlore.dev>
In-Reply-To: <396108@nixpkgs.nixlore.dev>
References: <396108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396108#issuecomment-2779605111
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1) I tried putting it in /home/nebula with both the directory and all files inside being chmod 777
2) I tried using agenix, which would decrypt and put the secret in the store
3) I tried using `sudo -u nebula-<network_name> cat /path/to/key` and it worked

Basically the only thing I haven't tried is inlining the secret dirently into the attr value.
