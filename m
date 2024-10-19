From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn3: 20 -> 23
Date: Sat, 19 Oct 2024 16:17:31 +0000
Message-ID: <349486.c2424041329@nixpkgs.nixlore.dev>
In-Reply-To: <349486@nixpkgs.nixlore.dev>
References: <349486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349486#issuecomment-2424041329
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there, given that #326623 already implements this **also** implementing the required changes in the `openvpn3` module, I suggest that we better take collective effort there fixing the unresolved issues (i.e. reported issues with non-systemd-resolved setup) rather that re-implement the PR partially from scratch.
