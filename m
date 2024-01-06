From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.apache-beam: 2.50.0 -> 2.54.0
Date: Sat, 06 Jan 2024 11:21:01 +0000
Message-ID: <278877.c1879643807@nixpkgs.nixlore.dev>
In-Reply-To: <278877@nixpkgs.nixlore.dev>
References: <278877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278877#issuecomment-1879643807
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we disable tests related to pandas, will checkPhase succeed?

The annoying thing is that tests are run in a multi-processing manner. The logs are very unclear and I can't infer what test is broken and how.
