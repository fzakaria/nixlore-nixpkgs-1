From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: add /etc/ssh/ssh_known_hosts2 to GlobalKnownHostsFile
Date: Sun, 06 Apr 2025 07:23:12 +0000
Message-ID: <394191.c2781281807@nixpkgs.nixlore.dev>
In-Reply-To: <394191@nixpkgs.nixlore.dev>
References: <394191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394191#issuecomment-2781281807
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that the name is not great! But this is the same name as what upstream uses in the [default configuration](https://github.com/openssh/openssh-portable/blob/f80fb819e5521e13f167edbcc3eed66e22ad0c2a/ssh_config.5#L974) so it would not be a name that NixOS invented. I feel like it makes sense to use that name because then it aligns NixOS with other distributions that don't change the default configuration and already load that file if it exists.
