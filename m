From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: assert that only one of the *Support arguments is true
Date: Thu, 28 Dec 2023 20:48:41 +0000
Message-ID: <275807.c1871480331@nixpkgs.nixlore.dev>
In-Reply-To: <275807@nixpkgs.nixlore.dev>
References: <275807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275807#issuecomment-1871480331
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So just default it to `!rocmSupport && !cudaSupport`?
