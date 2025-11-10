From: "noiioiu" <noiioiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Mon, 10 Nov 2025 21:12:10 +0000
Message-ID: <423945.c3513913304@nixpkgs.nixlore.dev>
In-Reply-To: <423945@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#issuecomment-3513913304
X-GitHub-Login: noiioiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure how to fix the UTF-8 encoding but I remember there was an issue where [`locale` was not in `PATH`](https://logs.ofborg.org/?key=nixos/nixpkgs.423945&attempt_id=1198a7c7-6c96-4c2c-be66-353282d777ec).

I'll try adding `locale` to `nativeInstallCheckInputs`.
