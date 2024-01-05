From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik: init at 2023.10.7
Date: Fri, 05 Jan 2024 10:21:04 +0000
Message-ID: <271885.c1878439754@nixpkgs.nixlore.dev>
In-Reply-To: <271885@nixpkgs.nixlore.dev>
References: <271885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271885#issuecomment-1878439754
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is already included, see here how I run it: https://github.com/jvanbruegge/lunchbox/blob/master/modules/authentik.nix#L58

thank you @jvanbruegge  it was quite helpful. Here is the [module](https://gist.github.com/anpin/ecbdb6625400908856ef9482eca3380c) I came up with, I've expanded most of the initial settings into options and did things like SSL import. It starts LDAP outpost too, although that requires some configuration to be done in the UI. Maybe I will find the time to finish it and upstream.
