From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.05] GNOME updates 2024-06-25
Date: Tue, 25 Jun 2024 21:01:07 +0000
Message-ID: <322490.c2189963008@nixpkgs.nixlore.dev>
In-Reply-To: <322490@nixpkgs.nixlore.dev>
References: <322490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322490#issuecomment-2189963008
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Though note that cherry-picks should be done with `-x` flag so that they can be matched to the original commit.

Also I am not sure about backporting the openvpn plugin – it is a bigger bump after all.
