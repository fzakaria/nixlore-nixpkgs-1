From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add-determinism: init at 0.5.0
Date: Fri, 31 Jan 2025 01:18:16 +0000
Message-ID: <376957.r2585454568@nixpkgs.nixlore.dev>
In-Reply-To: <376957@nixpkgs.nixlore.dev>
References: <376957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376957#pullrequestreview-2585454568
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also: is `marshalparse` really required? It seems to be using a pure rust implementation: https://github.com/keszybz/add-determinism?tab=readme-ov-file#pyc
