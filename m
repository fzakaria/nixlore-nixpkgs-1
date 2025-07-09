From: "TimEnglart" <TimEnglart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/recyclarr: add settings configuration option
Date: Wed, 09 Jul 2025 08:53:28 +0000
Message-ID: <393301.c3051757245@nixpkgs.nixlore.dev>
In-Reply-To: <393301@nixpkgs.nixlore.dev>
References: <393301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393301#issuecomment-3051757245
X-GitHub-Login: TimEnglart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @josephst! I have updated based on the suggestions. 

I do agree it is a bit confusing for both the paths since they are essentially synonyms. I found you also can't use a flag for the settings path hence the symlink; so I may make a request upstream if I manage to find the time.
