From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llama-swap: init at v137 & llama-swap: init module
Date: Wed, 18 Jun 2025 09:06:05 +0000
Message-ID: <417516.c2983331902@nixpkgs.nixlore.dev>
In-Reply-To: <417516@nixpkgs.nixlore.dev>
References: <417516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417516#issuecomment-2983331902
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for the module, I would expect it to run as a user service either here or via home-manager. Having multiple users hitting the same `llama-swap` instance is bound to bring pain.
