From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: v20 -> v23
Date: Mon, 07 Oct 2024 21:56:55 +0000
Message-ID: <326623.c2397990223@nixpkgs.nixlore.dev>
In-Reply-To: <326623@nixpkgs.nixlore.dev>
References: <326623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326623#issuecomment-2397990223
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dsommers, apologies for the long reply in this thread!

Thanks for your support from the upstream side of this PR and the details about `_dev` versioning :)

> I believe you're referring to the openvpn_username and openvpn_group settings via meson configure. These are primarily for package maintainers. I didn't want to hardcode openvpn into the main code base, in case some distributions would like to use a different user/group for OpenVPN - or even separate openvpn 2.x from openvpn3-linux. Again, this is a setting targetting distribution packagers primarily - and it defaults to openvpn//openvpn.

Exactly, these are the variables I was experimenting with. For now I've decided to stick to the defaults given the currently packaged `openvpn3` relies on them and that I've sees some non-trivial occurrences of the fixes `openvpn` in the upstream. So I guess user/group customization may come as a separate PR not to overcomplicate this one.
