From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix some more `sourceRoot`s
Date: Thu, 20 Mar 2025 12:03:12 +0000
Message-ID: <391287.c2740218891@nixpkgs.nixlore.dev>
In-Reply-To: <391287@nixpkgs.nixlore.dev>
References: <391287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391287#issuecomment-2740218891
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs to target staging. Changing xar and darwin.locale is a whole rebootstrap of Darwin.
