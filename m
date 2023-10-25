From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Wed, 25 Oct 2023 01:21:21 +0000
Message-ID: <263048.c1778324862@nixpkgs.nixlore.dev>
In-Reply-To: <263048@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#issuecomment-1778324862
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``torchmetrics`` tests are, as far as I can tell, completely broken.
The issue with the duplicate closures is somewhat resolved now though, just wish there was a better way.
I tested with ``pytorch-lightning`` having it's own custom ``torchmetrics`` too, the tests were still messed up.
