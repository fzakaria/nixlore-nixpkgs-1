From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: disable automatic advertise of HTTP/3 protocol support
Date: Sat, 23 Dec 2023 17:52:55 +0000
Message-ID: <275484.c1868340759@nixpkgs.nixlore.dev>
In-Reply-To: <275484@nixpkgs.nixlore.dev>
References: <275484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275484#issuecomment-1868340759
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Need to correct a comment in a commit?

Not really, it is understandable. User facing documentation however is important to get right

> I'm currently using this variant:

Great. The reason I champion a `extraLocationConfig` is because its description will help inform a user who are not that familiar with nginx of the shortcomings of `extraConfig` on the vhost block.
