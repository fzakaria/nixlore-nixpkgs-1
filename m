From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expresslrs-configurator: init at 1.7.11
Date: Fri, 22 Nov 2024 22:27:20 +0000
Message-ID: <337022.c2494976153@nixpkgs.nixlore.dev>
In-Reply-To: <337022@nixpkgs.nixlore.dev>
References: <337022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337022#issuecomment-2494976153
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> handling fatal error: Error: ENOENT, devices not found in /nix/store/rrb2ksvhh2dppdmp5f9zr59xhs8rmp94-expresslrs-configurator-1.7.2/share/expresslrs-configurator/app.asar

I think you need to patch https://github.com/ExpressLRS/ExpressLRS-Configurator/blob/1408d1a7b573876a83fa989430d925fb90f39fe3/src/main/main.ts#L336 to point to the proper path in $out.
