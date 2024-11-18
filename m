From: "blackxored" <blackxored@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazecor: rule for Dygma Defy serial dev
Date: Mon, 18 Nov 2024 18:04:31 +0000
Message-ID: <349215.c2483766265@nixpkgs.nixlore.dev>
In-Reply-To: <349215@nixpkgs.nixlore.dev>
References: <349215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349215#issuecomment-2483766265
X-GitHub-Login: blackxored
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, Bazecor i just weird, I removed the overlay I have with this patch and it seems to be working, I have no idea why. 
@gabyx Is `bazecor` under `services.udev.packages`? If you add it and it works without this patch we can probably close, if it doesn't (like it didn't for me back then), then can you try again making sure the right 60-dygma-rules is in your store?
