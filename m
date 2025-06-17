From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oxide-rs: 0.9.0+20241204.0.0 -> 0.12.0+20250604.0.0
Date: Tue, 17 Jun 2025 02:01:38 +0000
Message-ID: <403094.c2978684456@nixpkgs.nixlore.dev>
In-Reply-To: <403094@nixpkgs.nixlore.dev>
References: <403094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403094#issuecomment-2978684456
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last thing: I just noticed. @djacu do you know why we include `xtask`? https://github.com/NixOS/nixpkgs/pull/403094/files#diff-f27b3133165eadc6e286c098c4c8592a8b2d670f817eeeea40d45567840cc331R41 

It seems like its not needed and only for dev tooling but I wanted to double check with you.
