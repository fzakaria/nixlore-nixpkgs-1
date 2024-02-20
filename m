From: "nafiz1001" <nafiz1001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmalltalk-vm: 202206021410 -> 202312181441
Date: Tue, 20 Feb 2024 14:05:53 +0000
Message-ID: <286421.c1954287250@nixpkgs.nixlore.dev>
In-Reply-To: <286421@nixpkgs.nixlore.dev>
References: <286421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286421#issuecomment-1954287250
X-GitHub-Login: nafiz1001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, this module is dependent on npm-10.2.3. Can that dependency be avoided? It was causing conflict when I tried installing `nodejs_18`.
