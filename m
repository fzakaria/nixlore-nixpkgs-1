From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: Workaround Hydra darwin build problem
Date: Thu, 07 Nov 2024 19:58:50 +0000
Message-ID: <354192.c2463100368@nixpkgs.nixlore.dev>
In-Reply-To: <354192@nixpkgs.nixlore.dev>
References: <354192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354192#issuecomment-2463100368
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that we’re on a fairly old version of Swift and it’s possible this particular issue was already fixed upstream. But making Swift 5.10/6.0 happen is definitely a 25.05 task. It might be best just to bite the bullet on the old Ninja version for now.
