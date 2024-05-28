From: "jcelerier" <jcelerier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ossia-score: init at 3.2.3
Date: Tue, 28 May 2024 18:44:43 +0000
Message-ID: <315409.c2135896661@nixpkgs.nixlore.dev>
In-Reply-To: <315409@nixpkgs.nixlore.dev>
References: <315409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315409#issuecomment-2135896661
X-GitHub-Login: jcelerier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also, if there's any way I can easily add Nix builds to my github actions matrix to make sure there's no regressions, that would be great.

- here are the per-distro build scripts: https://github.com/ossia/score/tree/master/ci 
- the GH action script is pretty simple: https://github.com/ossia/score/blob/master/.github/workflows/builds.yaml#L106
