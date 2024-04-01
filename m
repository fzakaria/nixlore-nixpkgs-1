From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xz-5.6.x is trojaned (CVE-2024-3094)
Date: Mon, 01 Apr 2024 15:06:53 +0000
Message-ID: <300055.c2029910856@nixpkgs.nixlore.dev>
In-Reply-To: <300055@nixpkgs.nixlore.dev>
References: <300055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300055#issuecomment-2029910856
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another quick mitigation without mass rebuild is to pin Nixpkgs to 8db50d6f207f6e6bea072986fe5abfc955f04bfc (the parent of 5c7c19cc7ef416b2f4a154263c6d04a50bbac86c), right before the merge of #291205, if you wish to use unstable channels. The Nixpkgs 23.11 channels (both `release-23.11` and `nixos-23.11`) aren't affected.
