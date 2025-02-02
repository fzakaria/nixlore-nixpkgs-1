From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support: update hooks
Date: Sun, 02 Feb 2025 20:38:34 +0000
Message-ID: <378927.c2629546246@nixpkgs.nixlore.dev>
In-Reply-To: <378927@nixpkgs.nixlore.dev>
References: <378927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378927#issuecomment-2629546246
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I'd suggest ditching the addEnvHooks shenanigans here entirely, instead put it in postHooks.
