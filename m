From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: set idle timeout to 10s for sound cards
Date: Sun, 02 Jun 2024 16:27:42 +0000
Message-ID: <296841.c2143924036@nixpkgs.nixlore.dev>
In-Reply-To: <296841@nixpkgs.nixlore.dev>
References: <296841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296841#issuecomment-2143924036
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Devices that have this issue should have a quirk in the kernel to not suspend them.
