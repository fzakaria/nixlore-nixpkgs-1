From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] traefik: also substitute environment variables in dynamic config file
Date: Fri, 05 Jan 2024 19:46:31 +0000
Message-ID: <278965.c1879179333@nixpkgs.nixlore.dev>
In-Reply-To: <278965@nixpkgs.nixlore.dev>
References: <278965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278965#issuecomment-1879179333
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is necessary, traefik already supports go templating: https://doc.traefik.io/traefik/providers/file/#go-templating
