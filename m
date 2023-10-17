From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vcluster: incorrect version reported
Date: Tue, 17 Oct 2023 10:21:06 +0000
Message-ID: <261373.c1766118979@nixpkgs.nixlore.dev>
In-Reply-To: <261373@nixpkgs.nixlore.dev>
References: <261373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261373#issuecomment-1766118979
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure it's controlled by the RELEASE_VERSION env var, which the nix package currently doesn't seem to set.
