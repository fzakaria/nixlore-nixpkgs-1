From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multiout: add output{static,include}
Date: Mon, 21 Oct 2024 15:10:37 +0000
Message-ID: <328888.c2426967587@nixpkgs.nixlore.dev>
In-Reply-To: <328888@nixpkgs.nixlore.dev>
References: <328888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328888#issuecomment-2426967587
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we need to do anything special to make `include` a path `dev` propagates (or depends on) to avoid breaking existing stuff?
