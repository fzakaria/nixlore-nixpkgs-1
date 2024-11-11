From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven.mavenPatchPomHook: init, add to buildMavenPackage
Date: Mon, 11 Nov 2024 19:36:58 +0000
Message-ID: <355153.r2428016620@nixpkgs.nixlore.dev>
In-Reply-To: <355153@nixpkgs.nixlore.dev>
References: <355153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355153#pullrequestreview-2428016620
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

While the dependency isn't ideal, given that it works and is reliable, I think this is the best way to go about it. I would suggest an xmk alternative to jq otherwise. I don't personally use Maven so I don't have any test cases myself, but given everything else builds, this looks good to me.

Reviewed-by: Infinidoge <Infinidoge@users.noreply.github.com>
