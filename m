From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] databricks-cli: 0.229.0 -> 0.234.0
Date: Tue, 19 Nov 2024 10:36:42 +0000
Message-ID: <356926.c2485319673@nixpkgs.nixlore.dev>
In-Reply-To: <356926@nixpkgs.nixlore.dev>
References: <356926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356926#issuecomment-2485319673
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I realized that I should have added the comment about the test into the package declaration. @kfollesdal, should I fix it?

Think it is ok as it is now. The disabled `TestConsistentDatabricksSdkVersion` need network and you have added it under `# Need network`, so think that is enough.
