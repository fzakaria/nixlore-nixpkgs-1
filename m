From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] Virtualbox: 7.0.22 -> 7.1.4 (Qt6 support)
Date: Sat, 28 Dec 2024 14:02:04 +0000
Message-ID: <368266.c2564332429@nixpkgs.nixlore.dev>
In-Reply-To: <368266@nixpkgs.nixlore.dev>
References: <368266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368266#issuecomment-2564332429
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tested this PR on a real system and an existing VM continued to work, and creating new VM with unattended install and guest additions (tested bidirectional clipboard and display resize) worked too.
