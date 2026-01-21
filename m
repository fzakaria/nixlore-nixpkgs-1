From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbird: rework server and include new component
Date: Wed, 21 Jan 2026 19:20:08 +0000
Message-ID: <354032.c3780733870@nixpkgs.nixlore.dev>
In-Reply-To: <354032@nixpkgs.nixlore.dev>
References: <354032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354032#issuecomment-3780733870
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm not terribly happy with the multi-user situation in netbird right now, most features are only available on their cloud version.
> 
> @TheRealGramdalf Could you elaborate on what you mean with the multi-user situation? We're currently evaluating using netbird in an enterprise environment.

As far as I'm aware, the self hosted version does not allow you to sync permissions based on information from your IDP - it also seems like each user has their own network with their own individual peers, and I haven't found a way to link multiple accounts together so that user A can access peers from user B. Syncing permissions is available on the cloud version, not sure about multi-user networks.
