From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Allow separately specifying metadata and filesystem timestamps
Date: Wed, 25 Sep 2024 04:27:21 +0000
Message-ID: <327579.c2372891787@nixpkgs.nixlore.dev>
In-Reply-To: <327579@nixpkgs.nixlore.dev>
References: <327579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327579#issuecomment-2372891787
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a change to the default such that mtime will be epoch more often, unless someone overrides it.
