From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn3: 20 -> 21
Date: Mon, 25 Mar 2024 16:18:16 +0000
Message-ID: <295058.c2018387607@nixpkgs.nixlore.dev>
In-Reply-To: <295058@nixpkgs.nixlore.dev>
References: <295058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295058#issuecomment-2018387607
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out there are [DNS lookup domain related bugs in v21](https://github.com/OpenVPN/openvpn3-linux/issues/208#issuecomment-1807097626) that make it so that I don't want to use it myself. Between that and the glib issues, I guess it's best for nixpkgs to just wait for openvpn v22. Closing this PR.
