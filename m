From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: do not allow version skew when cross-building gcc
Date: Mon, 25 Nov 2024 07:09:57 +0000
Message-ID: <352821.c2497035716@nixpkgs.nixlore.dev>
In-Reply-To: <352821@nixpkgs.nixlore.dev>
References: <352821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352821#issuecomment-2497035716
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about that! This looks good to me and I’m happy to merge after eval. Do you know if the case where `build == target` but `build != host` is problematic?
