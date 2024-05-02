From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: token can't be changed after cluster init
Date: Thu, 02 May 2024 16:47:53 +0000
Message-ID: <308201.c2091044111@nixpkgs.nixlore.dev>
In-Reply-To: <308201@nixpkgs.nixlore.dev>
References: <308201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308201#issuecomment-2091044111
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks! Not sure how I missed those instructions.

It wasn't there when you first looked. Added it for you.

I agree with your points.

New issues should be opened for:
* Failing to clean-up processes and systemd units
* Changing directory structure for state/data or adding new parameters to K3s NixOS module.

Contributions are welcomed.

Best regards.
