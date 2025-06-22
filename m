From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/actual: doesn't explicitly create user
Date: Sun, 22 Jun 2025 07:51:26 +0000
Message-ID: <418907.c2994015985@nixpkgs.nixlore.dev>
In-Reply-To: <418907@nixpkgs.nixlore.dev>
References: <418907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418907#issuecomment-2994015985
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This service uses systemd's DynamicUser=true which allocates a UID and GID on demand. Why do you need to reference it at all?
