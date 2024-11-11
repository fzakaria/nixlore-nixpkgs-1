From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: disable some hanging Darwin Hydra builds
Date: Mon, 11 Nov 2024 08:41:15 +0000
Message-ID: <355159.c2467548955@nixpkgs.nixlore.dev>
In-Reply-To: <355159@nixpkgs.nixlore.dev>
References: <355159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355159#issuecomment-2467548955
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The others don’t seem that important but Bun would be unfortunate. If someone could investigate the issue before we resort to this that would be good. Also, the Hydra Darwin builders have had a lot of issues recently so we are sure this isn’t related to their general recent hanging problems?
