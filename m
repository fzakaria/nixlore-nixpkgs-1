From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powerdevil: build with ddcutil support
Date: Wed, 10 Jul 2024 05:26:57 +0000
Message-ID: <325966.c2219591336@nixpkgs.nixlore.dev>
In-Reply-To: <325966@nixpkgs.nixlore.dev>
References: <325966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325966#issuecomment-2219591336
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been brought up before. DDC/CI is very unreliable, and using it incorrectly can lead to permanently messing up your hardware. It should not be enabled by default.
