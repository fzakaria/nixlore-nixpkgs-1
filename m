From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supercronic: 0.2.30 -> 0.2.33
Date: Thu, 31 Oct 2024 18:52:33 +0000
Message-ID: <351622.r2408856381@nixpkgs.nixlore.dev>
In-Reply-To: <351622@nixpkgs.nixlore.dev>
References: <351622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351622#pullrequestreview-2408856381
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We should set ldflags `-X main.Version=${version}`
