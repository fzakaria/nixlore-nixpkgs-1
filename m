From: "ddelabru" <ddelabru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ersatz-jjy: init at 0.5
Date: Wed, 26 Feb 2025 04:03:36 +0000
Message-ID: <385114.c2683838631@nixpkgs.nixlore.dev>
In-Reply-To: <385114@nixpkgs.nixlore.dev>
References: <385114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385114#issuecomment-2683838631
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on the output of the test build on darwin, I'm going to push a fix upstream to remove the use of `quick_exit()`, which isn't available on that platform.
