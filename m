From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] afuse: fix darwin build
Date: Tue, 05 Nov 2024 20:18:29 +0000
Message-ID: <353727.c2458078198@nixpkgs.nixlore.dev>
In-Reply-To: <353727@nixpkgs.nixlore.dev>
References: <353727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353727#issuecomment-2458078198
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tjni Tried just patching out the configure check so that it doesn't try fdatasync on darwin.
