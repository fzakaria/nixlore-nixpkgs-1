From: "TheWrongMensch" <TheWrongMensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a way to add/modify devices in libratbag
Date: Thu, 18 Jun 2026 12:06:58 +0000
Message-ID: <309453.c4741766688@nixpkgs.nixlore.dev>
In-Reply-To: <309453@nixpkgs.nixlore.dev>
References: <309453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309453#issuecomment-4741766688
X-GitHub-Login: TheWrongMensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I have tried the config from mvnetbiz and if I run ratbag in verbose mode (sudo ratbagd --verbose=raw) I get the following output:

```
ratbag debug: New device: Logitech PRO 2 MOUSE
ratbag debug: Using data directory '/nix/store/bh3cp4ihyqmcyikb5lc9475bsybmb6bb-libratbag-0.18/share/libratbag'
ratbag debug: No data file found for 046d:40a8
``` 
but the file created via writeTextDir is in /nix/store/cgx4xnmaf84f7ra2a6ybn6l2z2waqgfz-logitech-pro-2-lightspeed.device

how can I redirect the data directory from ratbag

(that is the first time that I comment on github so please correct me, if I did something wrong)
