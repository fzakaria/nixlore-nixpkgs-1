From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.tapo: init at 2.11.0 python3Packages.plugp100: init at 3.13.1
Date: Sun, 26 Nov 2023 16:53:13 +0000
Message-ID: <268729.c1826833954@nixpkgs.nixlore.dev>
In-Reply-To: <268729@nixpkgs.nixlore.dev>
References: <268729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268729#issuecomment-1826833954
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I had no luck with pinning urllib3 to a version before 2.0. That always broke more things than whats broken right now.

Ideally the component would reach compatibility with 2.x. Maybe reach out with a patch?
