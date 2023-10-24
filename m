From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbox: 3.6.3 -> 3.6.6
Date: Tue, 24 Oct 2023 16:30:31 +0000
Message-ID: <261812.c1777603265@nixpkgs.nixlore.dev>
In-Reply-To: <261812@nixpkgs.nixlore.dev>
References: <261812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261812#issuecomment-1777603265
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt oooh, really good catch. It also seems a recent Postgresql upgrade made the tests fail. I'm pretty sure they passed when I submitted the PR. The psycopg issue can be handled here: #263168
