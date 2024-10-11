From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: immich on aarch64-linux
Date: Fri, 11 Oct 2024 14:04:16 +0000
Message-ID: <347911.c2407487502@nixpkgs.nixlore.dev>
In-Reply-To: <347911@nixpkgs.nixlore.dev>
References: <347911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347911#issuecomment-2407487502
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pgvecto-rs is supposedly at 0.3.0 in nixos-unstable (and if I remember correctly, that fixed build issues in aarch).
Your log shows that it's trying to build v0.2.1 🤔
