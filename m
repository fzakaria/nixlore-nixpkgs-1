From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse: remove opentracing optional dependencies
Date: Sat, 21 Oct 2023 13:57:51 +0000
Message-ID: <262542.r1691262355@nixpkgs.nixlore.dev>
In-Reply-To: <262542@nixpkgs.nixlore.dev>
References: <262542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262542#pullrequestreview-1691262355
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Requires a module update as well, as the extra is automatically requested, when it is configured. Also, maybe worth reporting upstream.
