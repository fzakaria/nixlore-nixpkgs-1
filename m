From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib/types: add `record` (simplified submodule)
Date: Sat, 06 Sep 2025 14:24:01 +0000
Message-ID: <334680.c3262272919@nixpkgs.nixlore.dev>
In-Reply-To: <334680@nixpkgs.nixlore.dev>
References: <334680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334680#issuecomment-3262272919
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After looking into this for a while the biggest foreseeable todos are

- Documentation generation. We need to turn a `mkField` into an artifical option for `optionAttrSetToDocList'` or look for another docs solution. Otherwise records will not have documentation fields. Native support for fields would be nice but requires changing a lot of tooling, such as search.nixos.org and probably the database thats running behind it.

- A bit more Testing
