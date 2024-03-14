From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn3: 20 -> 21
Date: Thu, 14 Mar 2024 14:18:58 +0000
Message-ID: <295058.r1936855869@nixpkgs.nixlore.dev>
In-Reply-To: <295058@nixpkgs.nixlore.dev>
References: <295058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295058#pullrequestreview-1936855869
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the contribution. LGTM!

An unfortunate caveat is that the OpenVPN3 part of the CLI is broken unless someone figures out the build (I couldn't) or until we get v22. Here is the tracking issue: #235986
