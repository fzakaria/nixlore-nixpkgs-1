From: "COLAMAroro" <COLAMAroro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pulsar : could git-remote-https be broken?
Date: Sun, 21 Apr 2024 20:23:42 +0000
Message-ID: <303142.c2068187827@nixpkgs.nixlore.dev>
In-Reply-To: <303142@nixpkgs.nixlore.dev>
References: <303142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303142#issuecomment-2068187827
X-GitHub-Login: COLAMAroro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it wasn't as hard as I thought it was going to be.
Probably not going to be able to backport because of the bump from 1.109.0 to 1.114.0, but feel free to try out the patch in #305825, targeting Unstable :)
