From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bespokesynth: Modernise, 1.2.1 -> 1.3.0
Date: Tue, 24 Dec 2024 23:25:35 +0000
Message-ID: <367767.c2561488042@nixpkgs.nixlore.dev>
In-Reply-To: <367767@nixpkgs.nixlore.dev>
References: <367767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367767#issuecomment-2561488042
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wish we didn't have to use a patch to do this, but the JUCE team doesn't accept pull requests, so we can't fix it upstream.

Maybe I'm abit naive: According to their [contribution guidelines](https://github.com/juce-framework/JUCE/blob/51d11a2be6d5c97ccf12b4e5e827006e19f0555a/.github/contributing.md), they do accept pull request. They will just not be merged into the public branches but into private branches instead, and their CLA must be signed. This seems to match what's happening in recently-closed PRs.

Am I missing something here?
