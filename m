From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvswitch: 3.1.1 -> 3.2.1, openvswitch-lts: 2.17.6 -> 2.17.8
Date: Fri, 15 Dec 2023 01:21:50 +0000
Message-ID: <274126.r1782994219@nixpkgs.nixlore.dev>
In-Reply-To: <274126@nixpkgs.nixlore.dev>
References: <274126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274126#pullrequestreview-1782994219
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Make the updateScript only update the derivation it was called for. Otherwise loving that we get an update script after all that time!
