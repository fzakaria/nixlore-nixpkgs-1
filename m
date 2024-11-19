From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ec2-net-utils: init at 2.5.4
Date: Tue, 19 Nov 2024 04:31:09 +0000
Message-ID: <355111.c2484685469@nixpkgs.nixlore.dev>
In-Reply-To: <355111@nixpkgs.nixlore.dev>
References: <355111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355111#issuecomment-2484685469
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Might want to add NixOS tests that check if the template units are available when this package is added to the systemd.packages NixOS option. I think there's some systemd-related helpers in the NixOS test utilities.

@commiterate That would be overkill. That's covered by the existing systemd test suite.
