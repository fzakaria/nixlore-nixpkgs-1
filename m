From: "cdombroski" <cdombroski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zwave-js-ui: 9.30.1 -> 9.31.0
Date: Sun, 09 Mar 2025 23:46:32 +0000
Message-ID: <385721.c2709136409@nixpkgs.nixlore.dev>
In-Reply-To: <385721@nixpkgs.nixlore.dev>
References: <385721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385721#issuecomment-2709136409
X-GitHub-Login: cdombroski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The service seems to no longer create that file at startup anymore. There's an existing PR (#380999) that includes a change to check for a different file that's still created
