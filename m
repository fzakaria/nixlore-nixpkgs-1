From: "cdombroski" <cdombroski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zwave-js-ui: 9.32.0 -> 10.0.3
Date: Wed, 26 Mar 2025 13:35:44 +0000
Message-ID: <392541.c2754426097@nixpkgs.nixlore.dev>
In-Reply-To: <392541@nixpkgs.nixlore.dev>
References: <392541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392541#issuecomment-2754426097
X-GitHub-Login: cdombroski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the darwin failures I think are typical, but the aarch linux fail is new, something about the node build process. It looks like it's not grabbing the esbuild platform specific dependency correctly. The esbuild dependency hasn't been changed for this version and was working before, so I'm not sure why it's not working now
