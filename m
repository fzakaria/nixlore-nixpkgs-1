From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: skip replication-rdbchannel test
Date: Fri, 04 Jul 2025 11:15:51 +0000
Message-ID: <422377.c3035683150@nixpkgs.nixlore.dev>
In-Reply-To: <422377@nixpkgs.nixlore.dev>
References: <422377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422377#issuecomment-3035683150
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not hide behind `lib.optionalString stdenv.hostPlatform.isAarch64`? The test doesn't fail on amd64
