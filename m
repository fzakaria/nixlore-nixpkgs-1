From: "petrzjunior" <petrzjunior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msieve: unbreak on GCC 14
Date: Tue, 25 Mar 2025 13:21:26 +0000
Message-ID: <392185.c2751244748@nixpkgs.nixlore.dev>
In-Reply-To: <392185@nixpkgs.nixlore.dev>
References: <392185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392185#issuecomment-2751244748
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this an upstream commit, or at least submitted upstream?

No. The project is not very active (though seeing occasional fixes). I did not find a way to contact the current maintainer Brian Gladman, but I will keep trying. This is simply a fix I developed after observing the differences between the code and GZip API. I built the app and tested that it works.
