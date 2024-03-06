From: "Tpuljak" <Tpuljak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daytona-bin: init at 0.9.0
Date: Wed, 06 Mar 2024 19:28:23 +0000
Message-ID: <293826.c1981630404@nixpkgs.nixlore.dev>
In-Reply-To: <293826@nixpkgs.nixlore.dev>
References: <293826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293826#issuecomment-1981630404
X-GitHub-Login: Tpuljak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @drupol,

Since we're new to packaging binaries for Nix, we'd love your input on how to approach this.

As stated in our License [here](https://github.com/daytonaio/daytona/tree/main#:~:text=We%20explicitly%20grant%20permission%20for%20you%20to%20make%20a%20build%20that%20includes%20our%20trademarks%20while%20developing%20Daytona%20itself.%20You%20may%20not%20publish%20or%20share%20the%20build%2C%20and%20you%20may%20not%20use%20that%20build%20to%20run%20Daytona%20for%20any%20other%20purpose.), the Daytona binary is built and distributed by the organization.

From your experience, does it make sense to include `daytonaio` in the maintainers entry of the package so that way it's clear that the organization is part of the packaging while you still maintain contribution rights?

We're talking with orgs with similar licenses to see the best way to approach this.

In the end, we'd love to give credit to you as well, of course, but we need to ensure that our license is covered.
