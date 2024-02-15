From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inochi-creator: init at 0.8.4, inochi-session: init at 0.8.3
Date: Thu, 15 Feb 2024 19:16:30 +0000
Message-ID: <288841.c1947031356@nixpkgs.nixlore.dev>
In-Reply-To: <288841@nixpkgs.nixlore.dev>
References: <288841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288841#issuecomment-1947031356
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like the CI check is complaining about this not using `pkgs/by-name`. As I am using a generic builder, I believe this should be ignored, though I am not 100% sure.
