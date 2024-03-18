From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: set idle timeout to 10s for sound cards
Date: Mon, 18 Mar 2024 09:39:01 +0000
Message-ID: <296841.c2003342420@nixpkgs.nixlore.dev>
In-Reply-To: <296841@nixpkgs.nixlore.dev>
References: <296841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296841#issuecomment-2003342420
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unrelated to sound, but for better power saving by default we might want to enable CONFIG_BT_HCIBTUSB_AUTOSUSPEND as well.
