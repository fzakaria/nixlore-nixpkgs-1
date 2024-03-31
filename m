From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo: avoid using system curl on darwin
Date: Sun, 31 Mar 2024 18:06:13 +0000
Message-ID: <300521.c2028848502@nixpkgs.nixlore.dev>
In-Reply-To: <300521@nixpkgs.nixlore.dev>
References: <300521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300521#issuecomment-2028848502
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you!

I'm going to take a closer look at this at some point this week, but it may take me a bit to conduct a proper review, as I'd like to test this on multiple major macOS versions. (My main suspicion is that this may be a Sonoma issue, not a Ventura one as noted in the rust-overlay PR.)
