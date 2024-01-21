From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rootless Podman container cannot resolve DNS after enabling systemd-resolved
Date: Sun, 21 Jan 2024 16:01:10 +0000
Message-ID: <282361.c1902679618@nixpkgs.nixlore.dev>
In-Reply-To: <282361@nixpkgs.nixlore.dev>
References: <282361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282361#issuecomment-1902679618
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, okay, I should've just checked the issues in slirp4netns for a split second there. An upstream bug report exists (`https://github.com/rootless-containers/slirp4netns/issues/333`) and this is most likely a duplicate for #231191, which contains a workaround.
