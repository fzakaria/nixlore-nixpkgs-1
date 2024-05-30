From: "dawidd6" <dawidd6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use Podman Quadlets at the user level
Date: Thu, 30 May 2024 17:35:10 +0000
Message-ID: <315158.c2140409255@nixpkgs.nixlore.dev>
In-Reply-To: <315158@nixpkgs.nixlore.dev>
References: <315158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315158#issuecomment-2140409255
X-GitHub-Login: dawidd6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed the quadlet systemd user generator is not found in /etc/systemd. I'm gonna take this one and try to come up with a fix in `systemd` NixOS module.
