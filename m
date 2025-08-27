From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: map kernel make flags to what zfs expects
Date: Wed, 27 Aug 2025 12:30:07 +0000
Message-ID: <408433.c3228015546@nixpkgs.nixlore.dev>
In-Reply-To: <408433@nixpkgs.nixlore.dev>
References: <408433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408433#issuecomment-3228015546
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais hi, this is apparently partially being implemented by your commit af5dd576e0830b5a5cfc6e56f58e2af4356abf82. but there is also a HOSTCC -> CC mapping needed.
