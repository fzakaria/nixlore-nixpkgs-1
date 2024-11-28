From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olympus{,-unwrapped}: init at 25.04.20.01
Date: Thu, 28 Nov 2024 16:48:31 +0000
Message-ID: <309327.c2506503206@nixpkgs.nixlore.dev>
In-Reply-To: <309327@nixpkgs.nixlore.dev>
References: <309327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309327#issuecomment-2506503206
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're welcome. You should've told me when you found that it didnt't work for you. Using the updater script is preferred over manual work because of the convenience and reliability. Yeah we clumsy humans tend to forget to update the hash and/or deps.nix from time to time while the updater script will always try to do that for us if it's written correctly.

For the build success, on my end it's probable that it just used the old source from my local nix store because the hash matched. I am not familiar with how ofborg works, so I don't know why it built it successfully.
