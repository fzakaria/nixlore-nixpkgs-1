From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: backport BaseDomain and ServerURL checks
Date: Tue, 10 Dec 2024 18:58:24 +0000
Message-ID: <358255.c2532626226@nixpkgs.nixlore.dev>
In-Reply-To: <358255@nixpkgs.nixlore.dev>
References: <358255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358255#issuecomment-2532626226
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are the darwin failures expected?

Not sure. The paches are not related to Darwin, but the package [seems](https://search.nixos.org/packages?channel=unstable&show=headscale&from=0&size=50&sort=relevance&type=packages&query=headscale) to be not excluded from it (and I don't see why it shouldn't).

I'll try rebasing, maybe something had changed in the meanwhile.
