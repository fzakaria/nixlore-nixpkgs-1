From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Session hangs when logging in too fast after boot
Date: Wed, 05 Jun 2024 12:06:51 +0000
Message-ID: <312772.c2149669867@nixpkgs.nixlore.dev>
In-Reply-To: <312772@nixpkgs.nixlore.dev>
References: <312772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312772#issuecomment-2149669867
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lig3 Do you perhaps have dash-to-dock enabled? If so make sure you have at least `gnomeExtensions.dash-to-dock` version 90 (it fixes [issue](https://github.com/micheleg/dash-to-dock/commit/936b8663d8f55f43e2784f844ec61264e4a697fb) that sounds similar to what you describe). If not, try to looking at the systemd journal.
