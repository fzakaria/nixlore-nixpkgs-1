From: "RafaelKr" <RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbird: rework server and include new component
Date: Wed, 21 Jan 2026 06:19:38 +0000
Message-ID: <354032.c3776390294@nixpkgs.nixlore.dev>
In-Reply-To: <354032@nixpkgs.nixlore.dev>
References: <354032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354032#issuecomment-3776390294
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not terribly happy with the multi-user situation in netbird right now, most features are only available on their cloud version.

@TheRealGramdalf Could you elaborate on what you mean with the multi-user situation? We're currently evaluating using netbird in an enterprise environment.

BTW with version 0.64.0 (released yesterday) coturn is not required anymore: https://github.com/netbirdio/netbird/releases/tag/v0.64.0
