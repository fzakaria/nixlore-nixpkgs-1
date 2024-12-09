From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package openstackclient-full should include pysocks
Date: Mon, 09 Dec 2024 17:45:22 +0000
Message-ID: <363644.c2528878613@nixpkgs.nixlore.dev>
In-Reply-To: <363644@nixpkgs.nixlore.dev>
References: <363644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363644#issuecomment-2528878613
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably don't want to overlay openstackclient-full but python-openstackclient instead. Please test the PR if that fixes the issue for you.
