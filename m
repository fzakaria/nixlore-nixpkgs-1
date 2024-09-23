From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build/launch failure: jcm-deepfilternet (easyeffects plugin)
Date: Mon, 23 Sep 2024 05:43:31 +0000
Message-ID: <335551.c2367278556@nixpkgs.nixlore.dev>
In-Reply-To: <335551@nixpkgs.nixlore.dev>
References: <335551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335551#issuecomment-2367278556
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It did work but now the service doesn't launch :( I did recursively reset the easyeffects' dconf keys, didn't help.
> 
> [logs.txt](https://github.com/user-attachments/files/16686863/logs.txt)

The logs are sadly not very useful, only containing `Failed to register: Unable to acquire bus name` errors over and over again. Perhaps you already have another instance of easyeffects running?

This also appears to be different from the original issue reported
