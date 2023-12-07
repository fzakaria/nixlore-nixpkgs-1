From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] raspberrypi-eeprom: 2023.01.11-138c0 -> 2023.10.30-2712
Date: Thu, 07 Dec 2023 03:05:13 +0000
Message-ID: <262105.r1769036472@nixpkgs.nixlore.dev>
In-Reply-To: <262105@nixpkgs.nixlore.dev>
References: <262105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262105#pullrequestreview-1769036472
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 262105` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- raspberrypi-eeprom

Seems to work, but i don't think any automated updates will work properly. The proposed changes intend to make the automatic updates by r-ryantm be more likely to work.

Please let me know if this is a bad idea or not.
