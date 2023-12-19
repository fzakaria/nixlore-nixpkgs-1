From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] waagent: cleanups
Date: Tue, 19 Dec 2023 12:02:51 +0000
Message-ID: <274220.c1862632720@nixpkgs.nixlore.dev>
In-Reply-To: <274220@nixpkgs.nixlore.dev>
References: <274220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274220#issuecomment-1862632720
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been running this for some time now.
 - waagent doesn't crash
 - I can make use of the udev rules to format the resource disk in initrd
 - The product_uuid node in /sys has the right permissions

@Atry , @dmytrokyrychuk do you have any further remarks, or is this good to merge?
